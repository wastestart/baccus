require "test_helper"

class ScheduleTest < ActiveSupport::TestCase

  def setup
    @schedule = Schedule.new(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), helper_number: 1)
  end

  test "helper number between 0 and 3 inclusive" do
    assert @schedule.valid?
    @schedule.helper_number = 4
    assert_not @schedule.valid?
    @schedule.helper_number = 0
    assert @schedule.valid?
    @schedule.helper_number = 3
    assert @schedule.valid?
    @schedule.helper_number = 2
    assert @schedule.valid?
    @schedule.helper_number = 1
    assert @schedule.valid?
    @schedule.helper_number = -1
    assert_not @schedule.valid?
  end
end
