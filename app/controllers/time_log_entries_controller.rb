class TimeLogEntriesController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :set_schedules_for_select, only: %i[ new create ]
  before_action :set_employee, only: %i[ index ]

  # GET /time_log_entries or /time_log_entries.json
  def index
    query = TimeLogEntry.eager_load(:time_log, :schedule, :employee_role, :duty_type)
    query = query.where(employee_id: @employee_id) if @employee_id.present?
    @query, page = ransack_query(query, "time_logs.date asc")

    @pagy, @time_log_entries = pagy(@query.result, page: page)
  end

  def new
    organisation = Organisation.first
    @time_log_entry = TimeLogEntry.new(time_log_id: params[:time_log_id], break_minutes: organisation&.default_break_minutes)
  end

  def create
    @time_log_entry = TimeLogEntry.new(time_log_entry_params)
    @time_log_entry.time_log_id = params[:time_log_id]

    respond_to do |format| 
      if @time_log_entry.save
        format.html { redirect_to edit_time_log_path(@time_log_entry.time_log_id), notice: "Time log entry was successfully created." }
        format.json { render :show, status: :created, location: @time_log_entry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @time_log_entry.errors, status: :unprocessable_entity }
        # add this line...
        format.turbo_stream { render turbo_stream: turbo_stream.replace('time-log-entry-form', partial: 'form', locals: {time_log_entry: @time_log_entry}), status: :unprocessable_entity }
      end
    end
  end

  private 

  def time_log_entry_params
    params.require(:time_log_entry).permit(:schedule_id, :employee_id, :start_time, :end_time, :employee_role_id, :duty_type_id, :hours_worked, :time_log_id, :break_minutes)
  end

  def set_schedules_for_select
    time_log = TimeLog.find(params[:time_log_id])
    @schedules_for_select = Schedule.eager_load(plan_occurrence: [plan: :waste_type]).where(date: time_log.date).or(Schedule.eager_load(plan_occurrence: [plan: :waste_type]).where(id: time_log.time_log_entries.pluck(:schedule_id))).order(:name).map{|s| ["#{s.name} (#{s.waste_type&.description})", s.id]}
  end
end
