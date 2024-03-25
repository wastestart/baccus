require "test_helper"

class UpdatePlanOccurrencesJobTest < ActiveJob::TestCase
  def setup
    @frequency = frequency_types(:one)
    @waste_type = waste_types(:one)
    @route_type = route_types(:one)
    @location = locations(:one)
    @orgainsation = organisations(:one)
  end

  test "should update plan occurrences" do
    plan = Plan.new(position: 1, name: "test plan", active: true, frequency_type: @frequency, waste_type: @waste_type, route_type: @route_type, location: @location, start_date: Time.zone.today)
    plan.save
    assert plan.valid?, plan.errors.full_messages

    assert_difference("PlanOccurrence.count", @orgainsation.build_in_advance_weeks + 1) do
      UpdatePlanOccurrencesJob.perform_now(plan.id)
    end

    assert_equal @orgainsation.build_in_advance_weeks + 1, plan.plan_occurrences.where(active: true).count

    perform_enqueued_jobs do
      assert_difference("PlanOccurrence.where(active: true).count", -(@orgainsation.build_in_advance_weeks + 1)) do
        plan.active = false
        plan.save
      end
    end

    perform_enqueued_jobs do
      assert_difference("PlanOccurrence.where(active: true).count", (@orgainsation.build_in_advance_weeks + 1)) do
        plan.active = true
        plan.save
      end
    end
  end
end
