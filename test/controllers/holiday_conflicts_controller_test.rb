require "test_helper"
require "nokogiri"

class HolidayConflictsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:sarah)
    @employee = employees(:trainee) # role one location one
    @employee_with_holidays = employees(:one) # role one location one
    @warn_level = holiday_warn_levels(:one) # role one location one
    @leave = duty_types(:three) # leave
  end

  test "should get index" do
    sign_in @user
    get holiday_conflicts_path(employee_id: @employee.id, start: "2021-01-01", end: "2021-12-31")

    assert_response :success
    doc = Nokogiri::HTML(response.body)
    h3_tag = doc.at("h3") # Retrieves the first <h3> tag in the HTML
    assert_equal "Holiday Entitlement Review", h3_tag.text.strip
    h3_tag = doc.css("h3")[1] # Retrieves the second <h3> tag in the HTML
    assert_equal "No Warning", h3_tag.text.strip

    PlannedAbsence.create(employee_id: @employee_with_holidays.id, duty_type_id: @leave.id, start_date: "2021-01-01", end_date: "2021-01-01")

    get holiday_conflicts_path(employee_id: @employee.id, start: "2021-01-01", end: "2021-12-31")
    assert_response :success
    doc = Nokogiri::HTML(response.body)
    h3_tag = doc.css("h3")[1] # Retrieves the second <h3> tag in the HTML
    assert_equal "Warning Level Reached", h3_tag.text.strip

    PlannedAbsence.create(employee_id: @employee_with_holidays.id, duty_type_id: @leave.id, start_date: "2021-02-01", end_date: "2021-02-01")

    get holiday_conflicts_path(employee_id: @employee.id, start: "2021-01-01", end: "2021-12-31")
    assert_response :success
    doc = Nokogiri::HTML(response.body)
    h3_tag = doc.css("h3")[1] # Retrieves the second <h3> tag in the HTML
    assert_equal "Stop Level Reached", h3_tag.text.strip
    p_tag = doc.css("li")[0] # Retrieves the second <p> tag in the HTML
    assert_equal "For the 01/01/2021 to 31/12/2021 period this holiday uses 261 days; remaining days after this holiday: -235", p_tag.text.strip
  end
end
