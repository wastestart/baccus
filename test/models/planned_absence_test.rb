require "test_helper"

class PlannedAbsenceTest < ActiveSupport::TestCase
  def setup
    @plan_occurrence_today = PlanOccurrence.create(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))
    @plan_occurrence_tomorrow = PlanOccurrence.create(date: Date.today + 1.days, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))
    @plan_occurrence_next_week = PlanOccurrence.create(date: Date.today + 7.days, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))
  end

  test "planned absence and plan occurrence exceptions - set up" do
    assert @plan_occurrence_today.valid?
    assert @plan_occurrence_tomorrow.valid?
    assert @plan_occurrence_next_week.valid?
  end
  
  test "planned absence and plan occurrence exceptions - adding absence" do
    assert_difference 'PlannedAbsence.count', 1 do
      assert_difference 'PlanOccurrenceException.count', 2 do
        PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence and deactiviate absence" do
    assert_difference 'PlannedAbsence.count', 1 do
      assert_difference 'PlanOccurrenceException.count', 2 do
        PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
      end
    end

    assert_no_difference 'PlannedAbsence.count' do
      assert_difference 'PlanOccurrenceException.count', -2 do
        PlannedAbsence.last.update(active: false)
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence and change end date forward and backward" do
    assert_difference 'PlannedAbsence.count', 1 do
      assert_difference 'PlanOccurrenceException.count', 2 do
        PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
      end
    end

    assert_no_difference 'PlannedAbsence.count' do
      assert_difference 'PlanOccurrenceException.count', -1 do
        PlannedAbsence.last.update(end_date: Date.today)
      end
    end

    assert_no_difference 'PlannedAbsence.count' do
      assert_difference 'PlanOccurrenceException.count', +2 do
        PlannedAbsence.last.update(end_date: Date.today + 7.days)
      end
    end    
  end   
  
  test "planned absence and plan occurrence exceptions - adding absence and change start date forward and backward" do
    assert_difference 'PlannedAbsence.count', 1 do
      assert_difference 'PlanOccurrenceException.count', 2 do
        PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
      end
    end

    assert_no_difference 'PlannedAbsence.count' do
      assert_difference 'PlanOccurrenceException.count', -1 do
        PlannedAbsence.last.update(start_date: Date.today + 1.days)
      end
    end

    assert_no_difference 'PlannedAbsence.count' do
      assert_difference 'PlanOccurrenceException.count', +1 do
        PlannedAbsence.last.update(start_date: Date.today - 1.days)
      end
    end    
  end

  test "planned absence and plan occurrence exceptions - adding absence not affecting occurrences " do
    assert_difference 'PlannedAbsence.count', 1 do
      assert_no_difference 'PlanOccurrenceException.count' do
        PlannedAbsence.create(employee: employees(:one), start_date: Date.today + 8.days, end_date: Date.today + 15.days, active: true, duty_type: duty_types(:one))
      end
    end
  end
end
