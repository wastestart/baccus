class ScheduleMaintenance < ApplicationRecord
  has_paper_trail
  belongs_to :location

  def off_road_vehicle_registration_nos
    Vehicle.where(id: off_road_vehicles).pluck(:registration_no).join(", ")
  end

  def spare_commercial_vehicle_registration_nos
    Vehicle.where(id: spare_commercial_vehicles).pluck(:registration_no).join(", ")
  end

  def spare_domestic_vehicle_registration_nos
    Vehicle.where(id: spare_domestic_vehicles).pluck(:registration_no).join(", ")
  end

  def spare_driver_names
    drivers = Employee.where(id: spare_drivers)
    drivers.map { |driver| driver.name }.join(", ")
  end

  def spare_helper_names
    helpers = Employee.where(id: spare_helpers)
    helpers.map { |helper| helper.name }.join(", ")
  end

  def spare_vehicle_registration_nos_for_commercial_vehicles
    registrations_nos = active_vehicles_for_location_commercial.pluck(:registration_no).join(", ")
    registrations_nos.empty? ? "None" : registrations_nos
  end

  def spare_vehicle_registration_nos_for_domestic_vehicles
    registrations_nos = active_vehicles_for_location_domestic.pluck(:registration_no).join(", ")
    registrations_nos.empty? ? "None" : registrations_nos
  end

  def spare_commercial_for_report
    if location.auto_determine_spare_vehicles
      spare_vehicle_registration_nos_for_commercial_vehicles
    else
      spare_commercial_vehicle_registration_nos
    end
  end

  def spare_domestic_for_report
    if location.auto_determine_spare_vehicles
      spare_vehicle_registration_nos_for_domestic_vehicles
    else
      spare_domestic_vehicle_registration_nos
    end
  end

  private

  def active_vehicles_for_location_not_off_road
    Vehicle.active.where(location_id: location_id).where.not(id: off_road_vehicles)
  end

  def active_vehicles_for_location_domestic
    domestic_route_type_ids = RouteType.where(domestic: true).pluck(:id)
    active_vehicles_for_location_not_off_road
      .where("restricted_route_types && ARRAY[?]::integer[]", domestic_route_type_ids)
      .where.not(id: allocated_vehicles)
  end

  def active_vehicles_for_location_commercial
    commercial_route_type_ids = RouteType.where(domestic: false).pluck(:id)
    active_vehicles_for_location_not_off_road
      .where("restricted_route_types = ARRAY[]::integer[] OR restricted_route_types && ARRAY[?]::integer[]", commercial_route_type_ids)
      .where.not(id: allocated_vehicles)
  end

  def allocated_vehicles
    Schedule.where(date: date).where.not(vehicle_id: nil).pluck(:vehicle_id)
  end
end
