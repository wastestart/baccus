# test/tasks/my_task_test.rb
require "test_helper"
require "rake"

class NightlyEmployeeEndDateUpdateTest < ActiveSupport::TestCase
  def setup
    @employee = employees(:five)
    create_plan_occurrences_with_employee(@employee, Time.zone.today - 8.days, 14)
    create_schedules_with_driver(@employee, Time.zone.today - 6.days, 12)
    @employee.update!(employment_end_date: Time.zone.today - 5.days)
    assert @employee.reload.active?
    @plan = plans(:one)
    @plan.update!(driver: @employee, helper_a: @employee, helper_b: @employee, helper_c: @employee)
    assert_plan_occurrence_counts
    assert_plan_counts
    assert_schedule_counts
    assert_time_log_entry_counts
  end

  test "assert that rake task updates employee end date" do
    Baccus::Application.load_tasks if Rake::Task.tasks.empty?
    Rake::Task["nightly_employee_end_date_update"].invoke
    assert_not @employee.reload.active?
    assert_plan_occurrence_counts(8)
    assert_plan_counts(0)
    assert_schedule_counts(6)
    assert_time_log_entry_counts(6)
  end

  private

  def assert_plan_occurrence_counts(expected_value = 15)
    assert_equal expected_value, PlanOccurrence.where(driver: @employee).count, "Driver count is incorrect"
    assert_equal expected_value, PlanOccurrence.where(helper_a: @employee).count, "Helper A count is incorrect"
    assert_equal expected_value, PlanOccurrence.where(helper_b: @employee).count, "Helper B count is incorrect"
    assert_equal expected_value, PlanOccurrence.where(helper_c: @employee).count, "Helper C count is incorrect"
    assert_equal expected_value, PlanOccurrence.where(trainee: @employee).count, "Trainee count is incorrect"
  end

  def assert_plan_counts(expected_value = 1)
    assert_equal expected_value, Plan.where(driver: @employee).count, "Driver count is incorrect"
    assert_equal expected_value, Plan.where(helper_a: @employee).count, "Helper A count is incorrect"
    assert_equal expected_value, Plan.where(helper_b: @employee).count, "Helper B count is incorrect"
    assert_equal expected_value, Plan.where(helper_c: @employee).count, "Helper C count is incorrect"
  end

  def assert_schedule_counts(expected_value = 13)
    assert_equal expected_value, Schedule.where(driver: @employee).count, "Driver count is incorrect"
  end

  def assert_time_log_entry_counts(expected_value = 13)
    assert_equal expected_value, TimeLogEntry.where(employee: @employee).count, "Time log entry count is incorrect"
  end
end
