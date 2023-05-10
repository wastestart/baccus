class TimeLogEntriesController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :set_time_log_entry, only: %i[  edit update ]
  before_action :set_schedules_for_select, only: %i[ new create edit update ]
  before_action :set_employee, only: %i[ index edit update ]

  # GET /time_log_entries or /time_log_entries.json
  def index
    query = TimeLogEntry.eager_load(:time_log, :schedule, :employee_role, :duty_type)
    query = query.where(employee_id: @employee_id) if @employee_id.present?
    @query, page = ransack_query(query, "time_logs.date asc")

    @pagy, @time_log_entries = pagy(@query.result, page: page)
  end

  def new
    organisation = Organisation.first
    schedule_id = params[:schedule_id]
    @path = schedule_id.present? ? schedule_time_log_time_log_entries_path(schedule_id) : time_log_time_log_entries_path
    @time_log_entry = TimeLogEntry.new(time_log_id: params[:time_log_id], break_minutes: organisation&.default_break_minutes, schedule_id: schedule_id)
  end

  def create
    @time_log_entry = TimeLogEntry.new(time_log_entry_params)
    @time_log_entry.time_log_id = params[:time_log_id]
    schedule_id = params[:schedule_id]
    post_path = schedule_id.present? ? schedule_time_log_time_log_entries_path(schedule_id) : time_log_time_log_entries_path
    redirect_path = schedule_id.present? ? edit_schedule_time_log_path(schedule_id, @time_log_entry.time_log_id) : edit_time_log_path(@time_log_entry.time_log_id)

    respond_to do |format| 
      if @time_log_entry.save
        format.html { redirect_to redirect_path, notice: "Time log entry was successfully created." }
        format.json { render :show, status: :created, location: @time_log_entry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @time_log_entry.errors, status: :unprocessable_entity }
        # add this line...
        format.turbo_stream { render turbo_stream: turbo_stream.replace('time-log-entry-form', partial: 'form', locals: {time_log_entry: @time_log_entry, path: post_path}), status: :unprocessable_entity }
      end
    end
  end

  def edit
    # at moment only called from employee time logs tab
    @path = employee_time_log_entry_path(@employee, @time_log_entry)
  end

  def update
    # at moment only called from employee time logs tab
    respond_to do |format|
      if @time_log_entry.update(time_log_entry_params)
        format.html { redirect_to employee_path(@employee, {tab: "times"}), notice: "Time log entry was successfully updated." }
        format.json { render :show, status: :ok, location: @time_log_entry }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @time_log_entry.errors, status: :unprocessable_entity }
        # add this line...
        format.turbo_stream { render turbo_stream: turbo_stream.replace('time-log-entry-form', partial: 'form', locals: {time_log_entry: @time_log_entry, path: employee_time_log_entry_path(@employee, @time_log_entry)}), status: :unprocessable_entity }
      end
    end
  end

  private 

  def time_log_entry_params
    params.require(:time_log_entry).permit(:schedule_id, :employee_id, :start_time, :end_time, :employee_role_id, :duty_type_id, :hours_worked, :time_log_id, :break_minutes)
  end

  def set_time_log_entry
    @time_log_entry = TimeLogEntry.find(params[:id])
  end

  def set_schedules_for_select
    time_log = @time_log_entry&.time_log || TimeLog.find(params[:time_log_id])
    @schedules_for_select = Schedule.eager_load(plan_occurrence: [plan: :waste_type]).where(date: time_log.date).or(Schedule.eager_load(plan_occurrence: [plan: :waste_type]).where(id: time_log.time_log_entries.pluck(:schedule_id))).order(:name).map{|s| ["#{s.name} (#{s.waste_type&.description})", s.id]}
  end
end
