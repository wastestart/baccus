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
  end

  test "should get new" do
    sign_in @sarah
    get new_plan_occurrences_schedule_path(plan_occurrences(:one))
    assert_response :success
  end

  test "should create schedule" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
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
end