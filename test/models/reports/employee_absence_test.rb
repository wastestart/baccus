require "test_helper"

class EmployeeAbsenceTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.today.beginning_of_month
    @last_month = @this_month.last_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @duty_type = duty_types(:one)
    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @last_month, end_date: @last_month, duty_type_id: @duty_type.id, notes: "Details")
    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @last_month, end_date: @this_month, duty_type_id: @duty_type.id, notes: "Details")
    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @this_month + 1.days, end_date: @next_month, duty_type_id: @duty_type.id, notes: "Details")
    PlannedAbsence.create!(employee_id: @employee_two.id, start_date: @this_month, end_date: @this_month, duty_type_id: @duty_type.id, notes: "Details")
    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @next_month, end_date: @next_month, duty_type_id: @duty_type.id, notes: "Details")
    PlannedAbsence.create!(employee_id: @employee_two.id, start_date: @last_month, end_date: @next_month, duty_type_id: @duty_type.id, notes: "Details")

    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "should be get data and filter by location" do
    run_standard_tests
  end

  test "should be get data and filter by location - employment_ends in future" do
    run_standard_tests(@next_month)
  end

  test "should respect the restricted_locations on user" do
    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 4, employee_absences.count

    Current.user = @sarah
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count
  end

  test "should get the correct data" do
    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 1, employee_absences.count

    employee_absence = employee_absences.first
    assert_equal @employee_two.id, employee_absence.employee_id
    assert_equal @duty_type.description, employee_absence.type
    assert_equal @last_month.strftime("%d/%m/%Y"), employee_absence.start_date
    assert_equal @next_month.strftime("%d/%m/%Y"), employee_absence.end_date
    assert_equal @employee_two.location.name, employee_absence.location
    assert_equal @employee_two.name, employee_absence.name
    assert_equal @employee_two.employee_role.description, employee_absence.role
  end

  test "should be get data even if employee is inactive" do
    @employee_one.update!(active: false)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count
  end

  test "should be get data and filter by include_agency correctly" do
    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count

    @employee_one.update!(agency: true)
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 0, employee_absences.count

    params = {report_parameters: {location_id: locations(:one).id, include_agency: "true"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count
  end

  test "shouln't get absences that start after employment ends" do
    @employee_one.update!(employment_end_date: @this_month)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 1, employee_absences.count, "second absence is excluded as started day after employment ended"
  end

  private

  def run_standard_tests(employment_end_date = nil)
    @employee_one.update!(employment_end_date: employment_end_date)
    @employee_two.update!(employment_end_date: employment_end_date)
    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count

    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 4, employee_absences.count

    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 2, employee_absences.count

    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 1, employee_absences.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_absences = Reports::EmployeeAbsence.run(params)
    assert_equal 3, employee_absences.count
  end
end
