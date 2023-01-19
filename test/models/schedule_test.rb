require "test_helper"

class ScheduleTest < ActiveSupport::TestCase

  def setup
    @new_schedule = Schedule.new(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), helper_number: 1)
    @schedule = schedules(:one)
  end

  test "helper number between 0 and 3 inclusive" do
    assert @new_schedule.valid?
    @new_schedule.helper_number = 4
    assert_not @new_schedule.valid?
    @new_schedule.helper_number = 0
    assert @new_schedule.valid?
    @new_schedule.helper_number = 3
    assert @new_schedule.valid?
    @new_schedule.helper_number = 2
    assert @new_schedule.valid?
    @new_schedule.helper_number = 1
    assert @new_schedule.valid?
    @new_schedule.helper_number = -1
    assert_not @new_schedule.valid?
  end

  test "set has_helper_numbers correctly" do 
    @schedule.update(helper_number: 0, helper_a: nil, helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 1, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 0, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 1, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: employees(:one), helper_b: employees(:two), helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: employees(:two), helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: employees(:two), helper_c: employees(:three))
    assert @schedule.has_helper_numbers
  end
end
