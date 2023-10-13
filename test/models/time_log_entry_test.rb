require "test_helper"

class TimeLogEntryTest < ActiveSupport::TestCase
  setup do
    @time_log_entry = time_log_entries(:one)
  end

  test "calculate hours worked" do
    @time_log_entry.start_time = "Thu, 05 Jan 2023 10:00:00".to_time
    @time_log_entry.end_time = "Thu, 05 Jan 2023 10:00:00".to_time
    @time_log_entry.save
    assert_equal 0, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 0.08, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 25.minutes
    @time_log_entry.save
    assert_equal 0.5, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 20.minutes
    @time_log_entry.save
    assert_equal 0.83, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 0.92, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 10.minutes
    @time_log_entry.save
    assert_equal 1.08, @time_log_entry.hours_worked
  end

  test "calculate hours worked - date different" do
    # rails saves date with time from form so if save on different days can be problematic
    @time_log_entry.start_time = "Thu, 05 Jan 2023 10:00:00".to_time
    @time_log_entry.end_time = "Wed, 04 Jan 2023 10:00:00".to_time
    @time_log_entry.save
    assert_equal 0, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 0.08, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 25.minutes
    @time_log_entry.save
    assert_equal 0.5, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 20.minutes
    @time_log_entry.save
    assert_equal 0.83, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 0.92, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 10.minutes
    @time_log_entry.save
    assert_equal 1.08, @time_log_entry.hours_worked

    @time_log_entry.end_time = nil
    @time_log_entry.start_time = nil
    @time_log_entry.save
    assert_nil @time_log_entry.hours_worked
  end

  test "calculate hours worked - date different - start time previous day" do
    # rails saves date with time from form so if save on different days can be problematic
    @time_log_entry.start_time = "Thu, 05 Jan 2023 23:00:00".to_time
    @time_log_entry.end_time = "Wed, 04 Jan 2023 01:00:00".to_time
    @time_log_entry.save
    assert_equal 2, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 2.08, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 25.minutes
    @time_log_entry.save
    assert_equal 2.5, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 20.minutes
    @time_log_entry.save
    assert_equal 2.83, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 5.minutes
    @time_log_entry.save
    assert_equal 2.92, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 10.minutes
    @time_log_entry.save
    assert_equal 3.08, @time_log_entry.hours_worked

    @time_log_entry.start_time = "Thu, 05 Jan 2023 00:05:00".to_time
    @time_log_entry.save
    assert_equal 2.00, @time_log_entry.hours_worked

    @time_log_entry.end_time = nil
    @time_log_entry.start_time = nil
    @time_log_entry.save
    assert_nil @time_log_entry.hours_worked
  end

  test "calculate hours worked - with breaks" do
    @time_log_entry.start_time = "Thu, 05 Jan 2023 10:00:00".to_time
    @time_log_entry.end_time = "Thu, 05 Jan 2023 11:15:00".to_time
    @time_log_entry.save
    assert_equal 1.25, @time_log_entry.hours_worked

    @time_log_entry.break_minutes = 30
    @time_log_entry.save
    assert_equal 0.75, @time_log_entry.hours_worked

    @time_log_entry.break_minutes = 20
    @time_log_entry.save
    assert_equal 0.92, @time_log_entry.hours_worked

    @time_log_entry.end_time = @time_log_entry.end_time + 10.minutes
    @time_log_entry.save
    assert_equal 1.08, @time_log_entry.hours_worked

    @time_log_entry.break_minutes = 85
    @time_log_entry.save
    assert_equal 0, @time_log_entry.hours_worked
  end
end
