class TimeLogsController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!
  before_action :set_time_log, only: %i[show edit update]
  before_action :set_select_options, only: %i[edit update]

  # GET /time_logs or /time_logs.json
  def index
    @query, page = ransack_query(TimeLog.eager_load(:location), "date desc")

    @pagy, @time_logs = pagy(@query.result, page: page)
  end

  # GET /time_logs/1 or /time_logs/1.json
  def show
  end

  # GET /time_logs/1/edit
  def edit
    @close_path = @schedule.present? ? with_tab_param(schedules_path) : time_logs_path
  end

  # PATCH/PUT /time_logs/1 or /time_logs/1.json
  def update
    respond_to do |format|
      if @time_log.update(time_log_params)
        format.html { redirect_to time_logs_path, notice: "Time log was successfully updated." }
        format.turbo_stream do
          time_log_params[:time_log_entries_attributes].each do |key, value|
            broadcast_complete_status(value[:id])
          end
          head :ok
        end
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @time_log.errors, status: :unprocessable_entity }
        format.turbo_stream { head :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_time_log
    schedule_id = params[:schedule_id]

    if schedule_id.present?
      @schedule = Schedule.find_by(id: schedule_id)
      base_query = TimeLogEntry.where(time_log_id: params[:id]).where(schedule_id: schedule_id)
      @time_log = TimeLog.eager_load(time_log_entries: [:employee, schedule: [:waste_type]]).merge(base_query).find_by(id: params[:id])
    else
      base_query = TimeLogEntry.where(time_log_id: params[:id])
      @query, page = ransack_query(base_query, "", {}, ["complete_not_eq"])
      @time_log = TimeLog.eager_load(time_log_entries: [:employee, schedule: [:waste_type]]).merge(@query.result).find_by(id: params[:id])
      # if user selects incompatible filters, the query will return no results so return this time log instead
      @time_log = TimeLog.eager_load(time_log_entries: [:employee, schedule: [:waste_type]]).find_by(id: params[:id]) if @time_log.nil?
    end
  end

  # do this once here as it's used in the detail form and the form is rendered multiple times
  def set_select_options
    @schedules_for_select = Schedule.eager_load(:waste_type, plan_occurrence: [plan: :waste_type]).where(date: @time_log.date).or(Schedule.eager_load(:waste_type, plan_occurrence: [plan: :waste_type]).where(id: @time_log.time_log_entries.pluck(:schedule_id))).order(:name).map { |s| ["#{s.name} (#{s.waste_type&.description})", s.id] }
    @employees_for_select = Employee.where(active: true).or(Employee.where(id: @time_log.time_log_entries.pluck(:employee_id))).order(:last_name).map { |e| [e.name, e.id] }
    @duty_types_for_select = DutyType.where(active: true).or(DutyType.where(id: @time_log.time_log_entries.pluck(:duty_type_id))).order(:description).map { |d| [d.description, d.id] }
    @employee_roles_for_select = EmployeeRole.where(active: true).or(EmployeeRole.where(id: @time_log.time_log_entries.pluck(:employee_role_id))).order(:description).map { |e| [e.description, e.id] }

    # for the filter form if someone refreshes page with query string params in the url
    # we won't have the time log entries loaded so we need to load them here
    filter_time_log = TimeLog.eager_load(:time_log_entries).find_by(id: @time_log.id)
    @schedules_for_filter = Schedule.eager_load(:waste_type).where(id: filter_time_log.time_log_entries.pluck(:schedule_id)).order(:name).map { |s| ["#{s.name} (#{s.waste_type&.description})", s.id] }
    @employees_for_filter = Employee.where(id: filter_time_log.time_log_entries.pluck(:employee_id)).order(:last_name).map { |e| [e.name, e.id] }
  end

  # Only allow a list of trusted parameters through.
  def time_log_params
    params.require(:time_log).permit(:date, :notes,
      time_log_entries_attributes: [:id, :schedule_id, :employee_id, :start_time, :end_time, :employee_role_id, :duty_type_id, :hours_worked, :break_minutes, :_destroy])
  end

  def broadcast_complete_status(time_log_entry_id)
    time_log_entry = TimeLogEntry.find(time_log_entry_id)
    return if time_log_entry.nil?

    Turbo::StreamsChannel.broadcast_update_to(
      "time_log_entry_#{time_log_entry.id}",
      target: "time_log_entry_#{time_log_entry.id}_complete",
      partial: "time_logs/time_log_entry_complete_status", locals: {time_log_entry: time_log_entry}
    )
  end
end
