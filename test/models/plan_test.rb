require "test_helper"

class PlanTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper # needed for assert_enqueued_with helper
  
  test "save should enqueue UpdatePlanOccurrencesJob" do
    assert_enqueued_with(job: UpdatePlanOccurrencesJob) do
      Plan.create(name: "test plan", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: locations(:one), start: Time.zone.today)
    end
  end
end
