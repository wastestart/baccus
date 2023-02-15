require "test_helper"

class PlanOccurrences::SchedulesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)

    @start = Time.zone.today
    @old_vehicle = vehicles(:one)
    @location = locations(:one)
    @plan = Plan.new(name: "test plan", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: @start, position: 76, helper_number: 2)    
    @plan.save
    @plan.update_plan_occurrences   
    
    @plan_one = Plan.create(name: "test plan 1", 
                            active: true, 
                            position: 1, 
                            frequency_type: frequency_types(:one), 
                            waste_type: waste_types(:one), 
                            route_type: route_types(:one), 
                            location: locations(:three), 
                            vehicle: vehicles(:one),
                            driver: employees(:one),
                            helper_a: employees(:two),
                            helper_b: employees(:three),
                            helper_c: employees(:four),
                            start_date: @start + 1.day)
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
    @plan_one.create_plan_occurrence_for_date(@start + 1.day)
    @plan_two.create_plan_occurrence_for_date(@start + 1.day) 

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

  test "should get new" do
    sign_in @sarah
    get new_plan_occurrences_schedule_path(plan_occurrences(:one))
    assert_response :success
  end

  test "should create schedule" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: { date: Date.today, open: "true" })
    end

    assert_redirected_to schedules_path(params: { query: {date_eq: Date.today} })
    schedule = Schedule.last
    assert_equal @location, schedule.location
    assert_equal @old_vehicle, schedule.vehicle
    assert_equal plan_occurrence, schedule.plan_occurrence
    assert_equal 76, schedule.position
    assert_equal 2, schedule.helper_number
    assert_equal employees(:trainee), schedule.trainee
  end


  test "should create schedule - redirect plan_occurrences_path" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: { date: Date.today, open: "false" })
    end

    assert_redirected_to plan_occurrences_path(params: { query: {date_eq: Date.today} })
    schedule = Schedule.last
    assert_equal @location, schedule.location
    assert_equal @old_vehicle, schedule.vehicle
    assert_equal plan_occurrence, schedule.plan_occurrence
    assert_equal 76, schedule.position
    assert_equal 2, schedule.helper_number    
  end


  test "should not create schedule not expected outlet" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_no_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: { date: Date.today, open: "true", location_id: locations(:two).id })
    end

    assert_redirected_to schedules_path(params: { query: {date_eq: Date.today} })
  end  

  test "should create schedule expected outlet" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: { date: Date.today, open: "true", location_id: locations(:one).id })
    end

    assert_redirected_to schedules_path(params: { query: {date_eq: Date.today} })
    schedule = Schedule.last
    assert_equal @location, schedule.location
    assert_equal @old_vehicle, schedule.vehicle
    assert_equal plan_occurrence, schedule.plan_occurrence
  end  


  test "should create schedules and time_log entries" do
    start_date = @start + 1.day
    sign_in @sarah
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_one).count
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_two).count
    assert_equal 0, PlanOccurrence.where(date: start_date, plan: @plan_three).count

    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_two).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)

    assert_difference("Schedule.count", 2) do
      assert_difference("TimeLog.count", 2) do
        assert_difference("TimeLogEntry.count", 9) do
          post plan_occurrences_schedules_path, params: { date: start_date }
        end
      end
    end

    assert_equal 2, TimeLog.where(date: start_date).count, "should have two time logs one per location"

    @plan_three.create_plan_occurrence_for_date(start_date)
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_three).count
    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_three).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)

    assert_difference("Schedule.count", 1) do
      assert_no_difference("TimeLog.count") do
        assert_difference("TimeLogEntry.count", 3) do
          post plan_occurrences_schedules_path, params: { date: start_date }
        end
      end
    end
  end  
end