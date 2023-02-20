class ScheduleMaintenancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule_maintenance, only: %i[ edit update ]

  def new
    location = Location.find(params[:location_id])
    @schedule_maintenance = ScheduleMaintenance.find_or_create_by(date: params[:date], location_id: location.id) do |schedule_maintenance|
      schedule_maintenance.on_call_notes = location.default_on_call_notes
    end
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
      @schedule_maintenance = ScheduleMaintenance.find(params[:id])
    end

    def schedule_maintenance_params
      params.require(:schedule_maintenance).permit(:date, :location_id, :on_call_notes, spare_commercial_vehicles: [], spare_domestic_vehicles: [], spare_drivers: [], spare_helpers: [], off_road_vehicles: [])
    end
end
