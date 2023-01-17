class ReportsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_report, only: %i[ show ]

  # GET /reports or /reports.json
  def index
    @reports = Report.where(active: true).order(:position)
  end

  # GET /reports/1 or /reports/1.json
  def show
    build_parameter_values
    @report_sections = @report.report_sections.order(:position)
    @params_for_excel = params
    respond_to do |format|
      format.html
      format.xlsx { render xlsx: "show", filename: @report.title }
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
          param_date = params[:date].to_date if params[:date].present?
          @date = param_date || Time.zone.today
        end
      end
    end
end
