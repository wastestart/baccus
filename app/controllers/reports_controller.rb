class ReportsController < ApplicationController
  layout :set_layout
  before_action :authenticate_user!
  before_action :set_report, only: %i[show]

  # GET /reports or /reports.json
  def index
    @reports = Report.where(active: true).order(:position)
  end

  # GET /reports/1 or /reports/1.json
  def show
    build_parameter_values
    build_excel_audit_params

    @report_sections = @report.report_sections.order(:position)
    @params_for_excel = params
    respond_to do |format|
      format.html
      format.xlsx { render xlsx: "show", filename: @report.print_title }
      format.pdf do
        pdf = report_pdf
        send_data pdf.render, filename: "#{@report.print_title}.pdf", type: "application/pdf", disposition: "inline"
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_report
    @report = Report.find(params[:id])
  end

  def build_parameter_values
    @report.report_parameters.each do |parameter|
      case parameter.field_type
      when "month"
        param_year = params[:date][:year].to_i if params[:date].present?
        param_month = params[:date][:month].to_i if params[:date].present?

        @start_year = Plan.minimum(:start_date)&.year || Time.zone.today.year
        month = param_month || Time.zone.today.month
        year = param_year || Time.zone.today.year
        @date = Date.new(year, month, 1)
      when "date"
        param_date = params[:report_parameters][:date].to_date if params[:report_parameters].present?
        @date = param_date || Time.zone.today
      when "date_range"
        param_start_date = params[:report_parameters][:start_date].to_date if params[:report_parameters].present?
        param_end_date = params[:report_parameters][:end_date].to_date if params[:report_parameters].present?
        if parameter.default == "yesterday-7"
          @start_date = param_start_date || Time.zone.today - 7.days
          @end_date = param_end_date || Time.zone.today - 1.days
        else
          @start_date = param_start_date || Time.zone.today
          @end_date = param_end_date || Time.zone.today + 6.days
        end
        @date = @start_date
      when "previous_week_date_range"
        param_start_date = params[:report_parameters][:start_date].to_date if params[:report_parameters].present?
        param_end_date = params[:report_parameters][:end_date].to_date if params[:report_parameters].present?
        @start_date = param_start_date || (Time.zone.today - 6.days).previous_monday
        @end_date = param_end_date || @start_date + 6.days
        @date = @start_date
      when "location_select"
        @location_id = params[:report_parameters][:location_id] if params[:report_parameters].present?
        @location_id = @location_id.flatten.reject(&:empty?) if @location_id.present? && @location_id.is_a?(Array)
      when "route_type_select"
        @route_type_id = params[:report_parameters][:route_type_id] if params[:report_parameters].present?
        @route_type_id = @route_type_id.flatten.reject(&:empty?) if @route_type_id.present? && @route_type_id.is_a?(Array)
      when "schedule_name"
        @schedule_name = params[:report_parameters][:schedule_name] if params[:report_parameters].present?
      when "include_agency"
        @include_agency = params[:report_parameters][:include_agency] == "true" if params[:report_parameters].present?
      when "all"
        @all = params[:report_parameters][:all] == "true" if params[:report_parameters].present?
      end
    end
  end

  def build_excel_audit_params
    @excel_audit_params = {}
    @report.report_parameters.each do |parameter|
      case parameter.field_type
      when "month"
        @excel_audit_params[:date] = @date
      when "date"
        @excel_audit_params[:date] = @date
      when "date_range"
        @excel_audit_params[:start_date] = @start_date
        @excel_audit_params[:end_date] = @end_date
      when "previous_week_date_range"
        @excel_audit_params[:start_date] = @start_date
        @excel_audit_params[:end_date] = @end_date
      when "location_select"
        @excel_audit_params[:location_id] = Location.where(id: @location_id)&.map(&:name) if @location_id.present?
      when "route_type_select"
        @excel_audit_params[:route_type_id] = RouteType.where(id: @route_type_id)&.map(&:description) if @route_type_id.present?
      when "schedule_name"
        @excel_audit_params[:schedule_name] = @schedule_name
      when "include_agency"
        @excel_audit_params[:include_agency] = @include_agency
      when "all"
        @excel_audit_params[:all] = @all
      end
    end
  end

  def report_pdf
    pdf = Prawn::Document.new(page_size: @report.page_size || "A4", page_layout: (@report.page_layout || "landscape").to_sym)

    @report.report_sections.each do |section|
      @results = section.run(params)
      @footers = section.footers(params)
      unless section.surpress_title
        pdf.float { pdf.text "#{@report.print_title} - #{section.display_subtitle(params)}", size: 20 }
        pdf.move_down 8
        pdf.line_width = 3
        # pdf.stroke_horizontal_rule
        pdf.line_width = 1
      end

      groups = report_groups(section)

      groups.each do |group|
        pdf.move_down 10

        if section.surpress_title
          if section.subtitle.present?
            pdf.text "#{@report.print_title} - #{section.subtitle} - #{group}", size: 20, style: :bold
          else
            pdf.text "#{@report.print_title} - #{group}", size: 20, style: :bold
          end
          pdf.line_width = 3
          pdf.stroke_horizontal_rule
          pdf.line_width = 1
          pdf.move_down 10
        end

        if section.display_group_title
          pdf.move_down 10
          pdf.text group.to_s, size: 18, style: :bold
        end

        array = []
        row_colors = []
        array << section_headers(section, group)

        row_colors << nil
        table_data(group, section).each do |result|
          row = []
          section_fields(section).each do |column|
            row << if column.include?(".")
              result.send(column.split(".").first).send(column.split(".").last)
            else
              result.send(column) unless column.include?(".")
            end
          end
          row_colors << result.row_color if result.respond_to?(:row_color)
          row_colors << nil unless result.respond_to?(:row_color)
          array << row
        end

        pdf.table(array, column_widths: section_widths(section), cell_style: {size: 9, padding: 3, border_color: "DDDDDD", border_width: 1, borders: [:bottom], inline_format: true}) do
          row(0).size = 11
          row(0).font_style = :bold
          row(0).border_color = "000000"
          row(0).border_width = 2

          for i in 1..array.length - 1
            for j in 0..array[i].length - 1
              cells[i, j].background_color = row_colors[i] if row_colors[i].present?
            end
          end
        end

        if @footers.present?
          @footer = @footers.find { |f| f[:name] == group }
          if @footer.present?
            if @footer[:top_title].present?
              pdf.move_down 10
              pdf.text @footer[:top_title], size: 16, style: :bold
            end
            pdf.move_down 10
            pdf.text @footer[:title], size: 14, style: :bold
            if @footer[:array].length > 0
              pdf.table(@footer[:array], column_widths: @footer[:widths], cell_style: {size: 10, padding: 4, border_color: "DDDDDD", border_width: 1.5, borders: [:bottom], inline_format: true})
            end
          end
        end

        if section.group_footers[group].present?
          pdf.move_down 5
          pdf.text section.group_footers[group].to_s, size: 9, style: :bold, align: :left
        end

        pdf.start_new_page unless group == "**ALL**" || group == groups.last || section.break_on_group == false
      end
    end

    pdf.number_pages "Printed: #{Time.zone.now.strftime("%d %B %Y")}. Page <page> of <total>.", {start_count_at: 0, page_filter: :all, at: [- 50, 0], align: :right, size: 9}
    pdf
  end

  def report_groups(section)
    if section.group_field.present?
      @results.map { |r| r.send(section.group_field) }.uniq
    else
      ["**ALL**"]
    end
  end

  def table_data(group, section)
    if group == "**ALL**"
      @results
    else
      @results.select { |r| r.send(section.group_field) == group }
    end
  end

  def set_layout
    if current_user.report_viewer
      # return custom layout for restricted users
      "application_restricted"
    else
      # return default layout for other users
      "application"
    end
  end

  def section_headers(section, group)
    headers = extract_headers(section, group)
    remove_indexed_element(headers, section)
  end

  def section_widths(section)
    widths = section.widths.dup
    index_to_remove = helper_c_remove_index(section)

    if index_to_remove.is_a?(Integer)
      width_to_distribute = widths.delete_at(index_to_remove)
      if widths.any? && width_to_distribute
        additional_width = (width_to_distribute.to_f / widths.length).floor
        widths.map! { |w| w + additional_width }
      end
    end

    widths
  end

  def section_fields(section)
    fields = section.fields.split(",")
    remove_indexed_element(fields, section)
  end

  def extract_headers(section, group)
    section.group_headers[group].present? ? section.group_headers[group].split(",") : section.headers.split(",")
  end

  def remove_indexed_element(array, section)
    index_to_remove = helper_c_remove_index(section)
    array.delete_at(index_to_remove) if index_to_remove.is_a?(Integer)
    array
  end

  def helper_c_remove_index(section)
    return nil if Current.user.user_schedule_tabs.empty?
    section.fields.split(",").index("helper_c")
  end
end
