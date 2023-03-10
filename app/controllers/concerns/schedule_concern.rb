
# frozen_string_literal: true

module ScheduleConcern
  extend ActiveSupport::Concern

  def get_off_road_vehicles(date)
    schedule_maintenances = ScheduleMaintenance.where(date: date)
    off_road_vehicles = []
    schedule_maintenances.each do |schedule_maintenance|
      off_road_vehicles = off_road_vehicles + schedule_maintenance.off_road_vehicles
    end
    off_road_vehicles
  end
end