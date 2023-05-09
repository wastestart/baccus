require "application_system_test_case"

class SchedulesTest < ApplicationSystemTestCase
  setup do
    @schedule = schedules(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit schedules_path
    assert_selector "h1", text: "Schedules"
  end

  test "should create schedule" do
    visit schedules_path
    click_on "Actions"
    click_on "New Adhoc Schedule"

    fill_in "Date", with: Time.zone.today
    fill_in "Name", with: "New Adhoc Schedule"
    fill_in "Notes", with: @schedule.notes
    select "MyString1", from: "Location"    
    select "MyString1", from: "Add Schedule Reason"
    select "MyString1", from: "Vehicle"
    select "MyString1", from: "Route Type"    
    select "MyString1", from: "Waste Type"
    click_on "Save"

    assert_selector "a", text: "New Adhoc Schedule"
  end

  test "should update Schedule" do
    Schedule.create!(date: Time.zone.today, name: "Brand New Schedule", notes: "New Notes", location_id: locations(:one).id, vehicle_id: vehicles(:one).id, route_type_id: route_types(:one).id, waste_type_id: waste_types(:one).id, active: true, adhoc: true, plan_modification_reason_id: plan_modification_reasons(:one))
    visit schedules_path
    click_on "Brand New Schedule", match: :first

    fill_in "Notes", with: "some additional notes"

    click_on "Save"

    assert_current_path schedules_path
  end
end
