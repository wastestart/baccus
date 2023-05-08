# frozen_string_literal: true

class Schedules::SpareVehicleWarningComponent < ApplicationComponent
  attr_reader :vehicle_id, :schedule

  def initialize(vehicle_id:, schedule:)
    @vehicle_id = vehicle_id
    @schedule = schedule
  end

  def using_spare_vehicle?
    schedule.maintenance_spare_vehicles.include?(vehicle_id)
  end
end
