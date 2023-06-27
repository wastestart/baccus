# frozen_string_literal: true

require "test_helper"

class Holidays::ConflictWarnComponentTest < ViewComponent::TestCase
  def test_component_renders_something_useful
    start_date = Date.today
    end_date = Date.today + 1.week
    employee = employees(:one)
    warn_level = HolidayWarnLevel.find_by(location_id: employee.location_id, employee_role_id: employee.employee_role_id)

    holidays = Holiday.joins(:employee).active.where("employees.location_id = ? AND employees.employee_role_id = ? ", employee.location_id, employee.employee_role_id)
    holidays = holidays.where("start_date BETWEEN :start AND :end OR end_date BETWEEN :start AND :end OR (start_date < :start AND end_date > :end)", start: start_date, end: end_date).order(:start_date)

    holiday_entitlement_checks = EmployeeHolidayCheck.check(employee, start_date, end_date, false, false)

    assert_equal(
      %(<h3 class="text-sm font-medium text-blue-800">Holiday Entitlement Review</h3><h3 class="text-sm font-medium text-green-800">No Warning</h3>),
      render_inline(Holidays::ConflictWarnComponent.new(holidays, warn_level, holiday_entitlement_checks)).css("h3").to_html
    )
  end
end
