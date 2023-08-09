require "test_helper"

class PlannedAbsenceTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper
  def setup
    @plan_occurrence_today = PlanOccurrence.create(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))
    @plan_occurrence_tomorrow = PlanOccurrence.create(date: Date.today + 1.days, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))
    @plan_occurrence_next_week = PlanOccurrence.create(date: Date.today + 7.days, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), vehicle: vehicles(:one))

    @schedule_today = Schedule.create(date: Date.today, driver: employees(:one), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:one), route_type: route_types(:one))
    @schedule_tomorrow = Schedule.create(date: Date.today + 1.days, driver: employees(:one), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:one), route_type: route_types(:one))
    @schedule_next_week = Schedule.create(date: Date.today + 7.days, driver: employees(:one), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:two), route_type: route_types(:two))

    @work_type = duty_types(:one)
    @sick_type = duty_types(:two)
  end

  test "planned absence and plan occurrence exceptions - set up" do
    assert @plan_occurrence_today.valid?
    assert @plan_occurrence_tomorrow.valid?
    assert @plan_occurrence_next_week.valid?
  end

  test "schedule are set up" do
    assert @schedule_today.valid?
    assert @schedule_tomorrow.valid?
    assert @schedule_next_week.valid?
  end

  test "planned absence and plan occurrence exceptions - adding absence" do
    assert_difference "PlannedAbsence.count", 1 do
      assert_difference "PlanOccurrenceException.count", 2 do
        assert_difference "ScheduleException.count", +2 do
          perform_enqueued_jobs do
            PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
          end
        end
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence and deactiviate absence" do
    assert_difference "PlannedAbsence.count", 1 do
      assert_difference "PlanOccurrenceException.count", 2 do
        assert_difference "ScheduleException.count", +2 do
          perform_enqueued_jobs do
            PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
          end
        end
      end
    end

    assert_no_difference "PlannedAbsence.count" do
      assert_difference "PlanOccurrenceException.count", -2 do
        assert_difference "ScheduleException.count", -2 do
          perform_enqueued_jobs do
            PlannedAbsence.last.update(active: false)
          end
        end
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence and change end date forward and backward" do
    assert_difference "PlannedAbsence.count", 1 do
      assert_difference "PlanOccurrenceException.count", 2 do
        assert_difference "ScheduleException.count", +2 do
          perform_enqueued_jobs do
            PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
          end
        end
      end
    end

    assert_no_difference "PlannedAbsence.count" do
      assert_difference "PlanOccurrenceException.count", -1 do
        assert_difference "ScheduleException.count", -1 do
          perform_enqueued_jobs do
            PlannedAbsence.last.update(end_date: Date.today)
          end
        end
      end
    end

    assert_no_difference "PlannedAbsence.count" do
      assert_difference "PlanOccurrenceException.count", +2 do
        assert_difference "ScheduleException.count", +2 do
          perform_enqueued_jobs do
            PlannedAbsence.last.update(end_date: Date.today + 7.days)
          end
        end
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence and change start date forward and backward" do
    assert_difference "PlannedAbsence.count", 1 do
      assert_difference "PlanOccurrenceException.count", 2 do
        assert_difference "ScheduleException.count", +2 do
          perform_enqueued_jobs do
            PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
          end
        end
      end
    end

    assert_no_difference "PlannedAbsence.count" do
      assert_difference "PlanOccurrenceException.count", -1 do
        assert_difference "ScheduleException.count", -1 do
          perform_enqueued_jobs do
            PlannedAbsence.last.update(start_date: Date.today + 1.days)
          end
        end
      end
    end

    assert_no_difference "PlannedAbsence.count" do
      assert_difference "PlanOccurrenceException.count", +1 do
        assert_difference "ScheduleException.count", +1 do
          perform_enqueued_jobs do
            PlannedAbsence.last.update(start_date: Date.today - 1.days)
          end
        end
      end
    end
  end

  test "planned absence and plan occurrence exceptions - adding absence not affecting occurrences " do
    assert_difference "PlannedAbsence.count", 1 do
      assert_no_difference "PlanOccurrenceException.count" do
        assert_no_difference "ScheduleException.count" do
          perform_enqueued_jobs do
            PlannedAbsence.create(employee: employees(:one), start_date: Date.today + 8.days, end_date: Date.today + 15.days, active: true, duty_type: duty_types(:one))
          end
        end
      end
    end
  end

  test "planned absence - schedule update time logs - with absence duty type" do
    time_log_entry_today = TimeLogEntry.find_by(schedule: @schedule_today, employee: employees(:one))
    time_log_entry_tomorrow = TimeLogEntry.find_by(schedule: @schedule_tomorrow, employee: employees(:one))
    assert_not_nil time_log_entry_today
    assert_not_nil time_log_entry_tomorrow
    assert_equal time_log_entry_today.duty_type, @work_type
    assert_equal time_log_entry_tomorrow.duty_type, @work_type
    perform_enqueued_jobs do
      PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: @sick_type)
    end
    time_log_entry_today.reload
    time_log_entry_tomorrow.reload
    assert_equal time_log_entry_today.duty_type, @sick_type
    assert_equal time_log_entry_tomorrow.duty_type, @sick_type
  end

  test "planned absence - schedule DO NOT update time logs - with absence duty type" do
    time_log_entry_today = TimeLogEntry.find_by(schedule: @schedule_today, employee: employees(:one))
    time_log_entry_tomorrow = TimeLogEntry.find_by(schedule: @schedule_tomorrow, employee: employees(:one))
    time_log_entry_next_week = TimeLogEntry.find_by(schedule: @schedule_next_week, employee: employees(:one))
    assert_not_nil time_log_entry_today
    assert_not_nil time_log_entry_tomorrow
    assert_not_nil time_log_entry_next_week
    assert_equal time_log_entry_today.duty_type, @work_type
    assert_equal time_log_entry_tomorrow.duty_type, @work_type
    assert_equal time_log_entry_next_week.duty_type, @work_type
    time_log_entry_today.update(duty_type: @work_type, start_time: Time.now, end_time: Time.now + 1.hour)
    time_log_entry_tomorrow.update(duty_type: @work_type, start_time: Time.now, end_time: Time.now + 1.hour)
    perform_enqueued_jobs do
      PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today + 7.days, active: true, duty_type: @sick_type)
    end
    time_log_entry_today.reload
    time_log_entry_tomorrow.reload
    time_log_entry_next_week.reload
    assert_equal time_log_entry_today.duty_type, @work_type
    assert_equal time_log_entry_tomorrow.duty_type, @work_type
    assert_equal time_log_entry_next_week.duty_type, @sick_type
  end

  test "if have prior planned absence and create time log update time log duty type" do
    PlannedAbsence.create(employee: employees(:five), start_date: Date.today + 1, end_date: Date.today + 7.days, active: true, duty_type: @sick_type)
    schedule_today = Schedule.create(date: Date.today, driver: employees(:five), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:one), route_type: route_types(:one))
    time_log_entry_today = TimeLogEntry.find_by(schedule: schedule_today, employee: employees(:five))
    assert_not_nil time_log_entry_today
    assert_equal time_log_entry_today.duty_type, @work_type, "do not update abscence not started yet"
    schedule_tomorrow = Schedule.create(date: Date.today + 1, driver: employees(:five), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:one), route_type: route_types(:one))
    time_log_entry_tomorrow = TimeLogEntry.find_by(schedule: schedule_tomorrow, employee: employees(:five))
    assert_not_nil time_log_entry_tomorrow
    assert_equal time_log_entry_tomorrow.duty_type, @sick_type, "do update abscence not started yet"
  end
end
