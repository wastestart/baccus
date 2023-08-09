require "test_helper"

class PlanOccurrenceTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper

  def setup
    @plan_occurrence_today = PlanOccurrence.create(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), helper_number: 1)
    @plan_occurrence_tomorrow = PlanOccurrence.create(date: Date.today + 1.days, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), helper_number: 1)

    perform_enqueued_jobs do
      @planned_absence_today = PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today, active: true, duty_type: duty_types(:one))
    end

    perform_enqueued_jobs do
      @planned_absence_today_and_tomorrow = PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
    end

    perform_enqueued_jobs do
      @extra_planned_absence_today_and_tomorrow = PlannedAbsence.create(employee: employees(:five), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
    end

    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @employee_three = employees(:three)
    @employee_four = employees(:four)
    @employee_five = employees(:five)
  end

  test "plan occurrence exceptions - set up" do
    assert @plan_occurrence_today.valid?
    assert @plan_occurrence_tomorrow.valid?
    assert @planned_absence_today.valid?
    assert @planned_absence_today_and_tomorrow.valid?
    assert @extra_planned_absence_today_and_tomorrow.valid?
    assert_equal 2, @plan_occurrence_today.plan_occurrence_exceptions.count
    assert_equal 1, @plan_occurrence_tomorrow.plan_occurrence_exceptions.count
  end

  test "plan occurrence exceptions - creating planned occurrence with absent staff" do
    assert_difference "PlanOccurrenceException.count", 2 do
      PlanOccurrence.create(date: Date.today, driver: @employee_two, helper_a: @employee_one, active: true, adhoc: true, location: locations(:one))
    end
  end

  test "plan occurrence exceptions - changing driver" do
    assert_difference "PlanOccurrenceException.count", -1 do
      @plan_occurrence_today.update(driver: @employee_three)
    end
    assert_equal 1, @plan_occurrence_today.plan_occurrence_exceptions.count
    assert_equal 1, @plan_occurrence_tomorrow.plan_occurrence_exceptions.count
  end

  test "plan occurrence exceptions - changing helper_a" do
    assert_difference "PlanOccurrenceException.count", -1 do
      @plan_occurrence_today.update(helper_a: @employee_four)
    end
    assert_equal 1, @plan_occurrence_today.plan_occurrence_exceptions.count
    assert_equal 1, @plan_occurrence_tomorrow.plan_occurrence_exceptions.count
  end

  test "plan occurrence exceptions - changing helper_b to absent employee" do
    assert_difference "PlanOccurrenceException.count", +1 do
      @plan_occurrence_today.update(helper_b: @employee_five)
    end
    assert_equal 3, @plan_occurrence_today.plan_occurrence_exceptions.count
  end

  test "plan occurrence exceptions - changing helper_b to present employee" do
    assert_no_difference "PlanOccurrenceException.count" do
      @plan_occurrence_today.update(helper_b: @employee_three)
    end
    assert_equal 2, @plan_occurrence_today.plan_occurrence_exceptions.count
    assert_equal 1, @plan_occurrence_tomorrow.plan_occurrence_exceptions.count
  end

  test "plan occurrence should have between 0 and 3 helpers" do
    @plan_occurrence_today.helper_number = 4
    assert_not @plan_occurrence_today.valid?
    @plan_occurrence_today.helper_number = 0
    assert @plan_occurrence_today.valid?
    @plan_occurrence_today.helper_number = 3
    assert @plan_occurrence_today.valid?
    @plan_occurrence_today.helper_number = 2
    assert @plan_occurrence_today.valid?
    @plan_occurrence_today.helper_number = 1
    assert @plan_occurrence_today.valid?
    @plan_occurrence_today.helper_number = -1
    assert_not @plan_occurrence_today.valid?
  end
end
