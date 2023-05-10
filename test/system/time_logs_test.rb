require "application_system_test_case"

class TimeLogsTest < ApplicationSystemTestCase
  setup do
    @time_log = time_logs(:one)
    @user = users(:bob)
    sign_in @user      
    @employee_five = employees(:five) 
    create_schedules_with_driver(@employee_five, Time.zone.today, 0)
    @schedule_name = "Schedule (#{0} - #{@employee_five.name})"
  end

  test "visiting the index" do
    visit time_logs_path
    assert_selector "h1", text: "Time Records"
  end

  test "open the time logs edit page" do
    visit time_logs_path
    click_on Time.zone.today.strftime("%d/%m/%Y"), match: :first
    assert_selector "h1", text: "Time Record"

    fill_in "Start", with: "08:00"
    fill_in "End", with: "10:03"

    assert_match /2.05/, page.html

    click_on "Close"

    assert_current_path time_logs_path
  end

  test "should create time log" do
    visit time_logs_path
    click_on Time.zone.today.strftime("%d/%m/%Y"), match: :first

    click_on "Add Time Entry"

    select @schedule_name, from: "Schedule"
    # Find the SlimSelect dropdown element for employee
    select_element = find(".ss-single-selected")
    select_element.click
    option_element = find(".ss-option", text: "Trent Reznor")
    option_element.click

    select "Sick", from: "time_log_entry_duty_type_id"
    select "MyString1", from: "time_log_entry_employee_role_id"
    
    fill_in "time_log_entry_start_time", with: "08:00"
    fill_in "time_log_entry_end_time", with: "12:00"
    fill_in "time_log_entry_break_minutes", with: "30"

    assert_match /3.5/, page.html

    click_on "Save"

    click_on "Close"

    assert_current_path time_logs_path
  end
end
