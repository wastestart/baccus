require "test_helper"

class BatchSchedulesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @start = Date.today
    @sarah = users(:sarah)
    @plan_one = Plan.create(name: "test plan 1", 
                            active: true, 
                            position: 1, 
                            frequency_type: frequency_types(:one), 
                            waste_type: waste_types(:one), 
                            route_type: route_types(:one), 
                            location: locations(:one), 
                            vehicle: vehicles(:one),
                            driver: employees(:one),
                            helper_a: employees(:two),
                            helper_b: employees(:three),
                            helper_c: employees(:four),
                            start_date: @start)
    @plan_two = Plan.create(name: "test plan 2", 
                            active: true, 
                            position: 2, 
                            frequency_type: frequency_types(:two), 
                            waste_type: waste_types(:two), 
                            route_type: route_types(:two), 
                            location: locations(:two), 
                            vehicle: vehicles(:two),
                            driver: employees(:five),
                            helper_a: employees(:four),
                            helper_b: employees(:two),
                            helper_c: employees(:one),
                            start_date: @start)
    @plan_one.create_plan_occurrence_for_date(@start)
    @plan_two.create_plan_occurrence_for_date(@start) 

    @plan_three = Plan.create(name: "test plan 2", 
                            active: true, 
                            frequency_type: frequency_types(:one), 
                            waste_type: waste_types(:two), 
                            route_type: route_types(:one), 
                            location: locations(:two), 
                            vehicle: vehicles(:one),
                            driver: employees(:three),
                            helper_a: employees(:five),
                            helper_b: nil,
                            helper_c: nil,
                            start_date: @start)    
  end

  test "should create schedules and time_log entries" do
    sign_in @sarah
    assert_equal 1, PlanOccurrence.where(date: @start, plan: @plan_one).count
    assert_equal 1, PlanOccurrence.where(date: @start, plan: @plan_two).count
    assert_equal 0, PlanOccurrence.where(date: @start, plan: @plan_three).count    

    assert_difference("Schedule.count", 2) do
      assert_difference("TimeLog.count", 2) do
        assert_difference("TimeLogEntry.count", 8) do
          post plan_occurrences_schedules_path, params: { date: @start }
        end
      end
    end

    assert_equal 2, TimeLog.where(date: @start).count, "should have two time logs one per location"

    @plan_three.create_plan_occurrence_for_date(@start)
    assert_equal 1, PlanOccurrence.where(date: @start, plan: @plan_three).count

    assert_difference("Schedule.count", 1) do
      assert_no_difference("TimeLog.count") do
        assert_difference("TimeLogEntry.count", 2) do
          post plan_occurrences_schedules_path, params: { date: @start }
        end
      end
    end
  end
end
