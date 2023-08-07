require "application_system_test_case"

class SchedulesTest < ApplicationSystemTestCase
  setup do
    @schedule = schedules(:one)
    @schedule.update(active: true, name: "Schedule Name")
    @user = users(:bob)
    sign_in @user
  end

  test "visiting the index" do
    # the test requires crfs to be turned on as token in the javascript for the higlihgts feature
    ActionController::Base.allow_forgery_protection = true
    visit schedules_path
    assert_selector "h1", text: "Schedules"
    visit schedules_path(params: {query: {date_eq: @schedule.date}})
    name = "#name_#{@schedule.id}"
    assert_selector name, text: "Schedule Name"
    element = find(name)
    assert_equal element.native.css_value("background-color"), "rgba(0, 0, 0, 0)"
    element.right_click
    check "Highlight"
    click_on "Apply"
    element = find(name)
    assert_equal element.native.css_value("background-color"), "rgba(254, 240, 138, 1)"
    element.right_click
    uncheck "highlight"
    click_on "Apply"
    element = find(name)
    assert_equal element.native.css_value("background-color"), "rgba(0, 0, 0, 0)"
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
