# frozen_string_literal: true

class Schedules::DoubleBookedVehicleWarningComponent < ApplicationComponent
  attr_reader :double_booked_vehicles, :vehicle_id, :schedule

  def initialize(double_booked_vehicles:, vehicle_id:, schedule:)
    @double_booked_vehicles = double_booked_vehicles
    @vehicle_id = vehicle_id
    @schedule = schedule
  end

  def double_booked? 
    return false if double_booked_vehicles.nil?

    double_booked_vehicles.include?(vehicle_id)
  end
end
