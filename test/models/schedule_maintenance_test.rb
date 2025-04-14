require "test_helper"

class ScheduleMaintenanceTest < ActiveSupport::TestCase
  setup do
    @location = Location.create(name: "new location")
    @route_type_commercial = RouteType.create!(description: "Commercial Test", domestic: false)
    @route_type_domestic = RouteType.create!(description: "Domestic Test", domestic: true)
    @schedule_maintenance = ScheduleMaintenance.create!(location: @location, date: Time.zone.today)
  end

  test "returns registration numbers of active commercial vehicles not in off-road" do
    # Create active commercial vehicles
    vehicle1 = Vehicle.create!(
      location: @location,
      registration_no: "COM001",
      restricted_route_types: [@route_type_commercial.id],
      active: true
    )
    vehicle2 = Vehicle.create!(
      location: @location,
      registration_no: "COM002",
      restricted_route_types: [@route_type_commercial.id],
      active: true
    )
    vehciledom = Vehicle.create!(
      location: @location,
      registration_no: "DOME1",
      restricted_route_types: [@route_type_domestic.id],
      active: true
    )

    # Create an off-road commercial vehicle
    off_road = Vehicle.create!(
      location: @location,
      registration_no: "OFF001",
      restricted_route_types: [@route_type_commercial.id],
      active: true
    )

    @schedule_maintenance.update!(off_road_vehicles: [off_road.id])

    assert_equal "COM001, COM002", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles

    vehicle1.update(active: false)

    assert_equal "COM002", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles

    Schedule.create!(
      route_type: @route_type_commercial,
      waste_type: waste_types(:one),
      date: Time.zone.today,
      vehicle: vehicle2,
      location: @location
    )

    assert_equal "None", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles, "one is inactive and two is on schedule"

    assert_equal "DOME1", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles

    vehciledom.update(restricted_route_types: [@route_type_commercial.id, @route_type_domestic.id])

    assert_equal "DOME1", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles
    assert_equal "DOME1", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles

    vehciledom.update(restricted_route_types: [])

    assert_equal "DOME1", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles
    assert_equal "None", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles
  end

  test "returns 'None' when no active commercial vehicles are available" do
    assert_equal "None", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles
  end

  test "returns registration numbers of active domestic vehicles not in off-road" do
    # Create active domestic vehicles
    vehicle1 = Vehicle.create!(
      location: @location,
      registration_no: "DOM001",
      restricted_route_types: [@route_type_domestic.id],
      active: true
    )
    vehicle2 = Vehicle.create!(
      location: @location,
      registration_no: "DOM002",
      restricted_route_types: [@route_type_domestic.id],
      active: true
    )
    Vehicle.create!(
      location: @location,
      registration_no: "COM001",
      restricted_route_types: [@route_type_commercial.id],
      active: true
    )

    # Create an off-road domestic vehicle
    off_road = Vehicle.create!(
      location: @location,
      registration_no: "OFF002",
      restricted_route_types: [@route_type_domestic.id],
      active: true
    )

    @schedule_maintenance.update!(off_road_vehicles: [off_road.id])

    assert_equal "DOM001, DOM002", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles

    vehicle1.update(active: false)

    assert_equal "DOM002", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles

    Schedule.create!(
      route_type: @route_type_commercial, # deliberately put dom vehicle on commercial schedule still should be unavailable
      waste_type: waste_types(:one),
      date: Time.zone.today,
      vehicle: vehicle2,
      location: @location
    )

    assert_equal "None", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles, "one is inactive and two is on schedule"

    assert_equal "COM001", @schedule_maintenance.spare_vehicle_registration_nos_for_commercial_vehicles
  end

  test "returns 'None' when no active domestic vehicles are available" do
    assert_equal "None", @schedule_maintenance.spare_vehicle_registration_nos_for_domestic_vehicles
  end
end
