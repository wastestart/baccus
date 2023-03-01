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
end
