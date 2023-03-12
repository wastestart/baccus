class ScheduleMaintenancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule_maintenance, only: %i[ new edit update ]
  before_action :set_previous_schedule_maintenance, only: %i[ new edit ]

  def new
  end

  def edit
  end

  def update
    respond_to do |format|
      if @schedule_maintenance.update(schedule_maintenance_params)
        format.html { redirect_to schedules_path, notice: "Schedule maintenance was successfully updated." }
        format.json { render :show, status: :created, location: @schedule_maintenance }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @schedule_maintenance.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('schedule-maintenance-form', partial: 'form', locals: {schedule_maintenance: @schedule_maintenance}), status: :unprocessable_entity }        
      end
    end
  end

  private
    def set_schedule_maintenance
      @schedule_maintenance = if params[:id].present? 
                                 ScheduleMaintenance.find(params[:id])
                              else 
                                  ScheduleMaintenance.find_or_create_by(date: params[:date], location_id: params[:location_id]) do |schedule_maintenance|
                                    schedule_maintenance.on_call_notes = Location.find_by(id: params[:location_id])&.default_on_call_notes
                                  end
                              end
    end

    def schedule_maintenance_params
      params.require(:schedule_maintenance).permit(:date, :location_id, :on_call_notes, spare_commercial_vehicles: [], spare_domestic_vehicles: [], spare_drivers: [], spare_helpers: [], off_road_vehicles: [])
    end

    def set_previous_schedule_maintenance
      @previous_schedule_maintenance = ScheduleMaintenance.where("date < ?", @schedule_maintenance.date).where(location_id: @schedule_maintenance.location_id).order(date: :desc).first
      @previous_schedule_maintenance = ScheduleMaintenance.new if @previous_schedule_maintenance.nil?
    end
end
