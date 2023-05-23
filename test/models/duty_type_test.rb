require "test_helper"

class DutyTypeTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper # needed for assert_enqueued_with helper
  
  def setup
    @duty_type = duty_types(:one)
    @bob = users(:bob)
  end

  test "enqueues job to calculate used days when duty type is updated" do
    assert_enqueued_with(job: UpdateEmployeeEntitlementUsedDaysJob) do
      @duty_type.update(description: "New name")
    end
  end
end
