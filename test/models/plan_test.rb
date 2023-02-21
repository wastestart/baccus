require "test_helper"

class PlanTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper # needed for assert_enqueued_with helper
  
  def setup 
    @start = Time.zone.today
    @old_vehicle = vehicles(:one)
    @location = locations(:one)
    @position = 99
    @helper_number = 2
    @plan = Plan.new(helper_number: @helper_number, name: "test plan", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: @start, position: @position)
    @driver = employees(:two)
    @helper_a = employees(:three)
    @helper_b = employees(:four)
    @helper_c = employees(:five)
    @new_vehicle = vehicles(:two)
    @plan_modification_reason = plan_modification_reasons(:one)
  end

  test "save should enqueue UpdatePlanOccurrencesJob" do
    assert_enqueued_with(job: UpdatePlanOccurrencesJob) do
      @plan.save
    end
  end

  test "update should update the plan_occurrence" do
    @plan.save
    assert_equal 0, @plan.plan_occurrences.count, "Plan should have no occurrences as created via job"
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.count

    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence, "Plan occurrence should exist for start date"
    assert_nil plan_occurrence.driver, "Plan occurrence should not have a driver"
    assert_nil plan_occurrence.helper_a, "Plan occurrence should not have a helper_a"
    assert_nil plan_occurrence.helper_b, "Plan occurrence should not have a helper_b"
    assert_nil plan_occurrence.helper_c, "Plan occurrence should not have a helper_c"
    assert_equal @old_vehicle, plan_occurrence.vehicle, "Plan occurrence should have a vehicle"
    assert_equal @location, plan_occurrence.location, "Plan occurrence should have a location"
    assert_equal @position, plan_occurrence.position, "Plan occurrence should have a position"
    assert_equal @helper_number, plan_occurrence.helper_number, "Plan occurrence should have a helper_number"

    @plan.update(driver: @driver, helper_a: @helper_a, helper_b: @helper_b, helper_c: @helper_c, vehicle: @new_vehicle, position: @position + 1, helper_number: @helper_number + 1)
    @plan.update_plan_occurrences
    plan_occurrence.reload
    assert_equal @driver, plan_occurrence.driver, "Plan occurrence should have a driver"
    assert_equal @helper_a, plan_occurrence.helper_a, "Plan occurrence should have a helper_a"
    assert_equal @helper_b, plan_occurrence.helper_b, "Plan occurrence should have a helper_b"
    assert_equal @helper_c, plan_occurrence.helper_c, "Plan occurrence should have a helper_c"
    assert_equal @new_vehicle, plan_occurrence.vehicle, "Plan occurrence should have updated vehicle"
    assert_equal @location, plan_occurrence.location, "Plan occurrence should have a location"
    assert_equal @position + 1, plan_occurrence.position, "Plan occurrence should have updated position"
    assert_equal @helper_number + 1, plan_occurrence.helper_number, "Plan occurrence should have updated helper_number"
  end


  test "update should not update the plane_occurrence if the occurence has not overridable reason except position" do
    # slightly debating on helper_number as well but will leave it for now as it is 50/50 on whether it should be overridable or not
    @plan.save
    assert_equal 0, @plan.plan_occurrences.count, "Plan should have no occurrences as created via job"
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.count

    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    plan_occurrence.update(plan_modification_reason: @plan_modification_reason)
    @plan.update(driver: @driver, helper_a: @helper_a, helper_b: @helper_b, helper_c: @helper_c, vehicle: @new_vehicle, position: @position + 1, helper_number: @helper_number + 1)
    @plan.update_plan_occurrences
    plan_occurrence.reload
    assert_nil plan_occurrence.driver, "Plan occurrence should not be updated to have a driver"
    assert_nil plan_occurrence.helper_a, "Plan occurrence should not be updated to have a helper_a"
    assert_nil plan_occurrence.helper_b, "Plan occurrence should not be updated to have a helper_b"
    assert_nil plan_occurrence.helper_c, "Plan occurrence should not be updated to have a helper_c"
    assert_equal @old_vehicle, plan_occurrence.vehicle, "Plan occurrence should not be updated vehicle to new_vehicle"
    assert_equal @location, plan_occurrence.location, "Plan occurrence should have a location"
    assert_equal @position + 1, plan_occurrence.position, "Plan occurrence should be updated position to position + 1"
    assert_equal @helper_number, plan_occurrence.helper_number, "Plan occurrence should not be updated helper_number to helper_number + 1"
  end

  test "should set day of week on save plan" do
    start_date = "1 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan sunday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 7, plan.day_of_week, "Plan should have day of week of 7"
    start_date = "2 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan monday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 1, plan.day_of_week, "Plan should have day of week of 1"
    start_date = "3 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan tuesday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 2, plan.day_of_week, "Plan should have day of week of 2"
    start_date = "4 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan wednesday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 3, plan.day_of_week, "Plan should have day of week of 3"
    start_date = "5 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan thursday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 4, plan.day_of_week, "Plan should have day of week of 4"
    start_date = "6 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan friday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 5, plan.day_of_week, "Plan should have day of week of 5"
    start_date = "7 Jan 2023".to_date
    plan = Plan.new(position: 1, name: "test plan saturday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan.save
    assert_equal 6, plan.day_of_week, "Plan should have day of week of 6"
  end


  test "should not maintain position within day location" do
    # as there are gaps in days and locations using act_as_list will not work
    start_date = "1 Jan 2023".to_date
    plan_one = Plan.new(position: 1, name: "test plan sunday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan_one.save
    plan_one.position = 1
    plan_one.save
    start_date = "8 Jan 2023".to_date
    plan_two = Plan.new(position: 1, name: "test plan sunday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date)
    plan_two.save
    assert_equal plan_one.day_of_week, plan_two.day_of_week, "Plan should have same day of week"
    assert_equal plan_one.location, plan_two.location, "Plan should have same location"
    plan_two.position = 1
    plan_two.save
    plan_one.reload
    plan_two.reload
    assert_equal 1, plan_one.position, "Plan should have position of 1"
    assert_equal 1, plan_two.position, "Plan should have position of 1"
    plan_three = Plan.new(position: 1, name: "test plan sunday", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: @location, vehicle: @old_vehicle, start_date: start_date, position: 2)
    plan_three.save    
    plan_one.reload
    plan_two.reload
    assert_equal 1, plan_two.position, "Plan should have position of 1"
    assert_equal 1, plan_one.position, "Plan should have position of 3"
    assert_equal 2, plan_three.position, "Plan should have position of 2"
  end

  test "should have between 0 and 3 helpers" do
    @plan.helper_number = 4
    assert_not @plan.valid?
    @plan.helper_number = 0
    assert @plan.valid?
    @plan.helper_number = 3
    assert @plan.valid?
    @plan.helper_number = 2
    assert @plan.valid?
    @plan.helper_number = 1
    assert @plan.valid?
    @plan.helper_number = -1
    assert_not @plan.valid?
  end

  test "modifying plan occurrence should set the modified state" do
    @plan.save
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.count

    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not plan_occurrence.modified

    plan_occurrence.update(driver: @driver, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(driver: nil, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified

    plan_occurrence.update(helper_a: @helper_a, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(helper_a: nil, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified

    plan_occurrence.update(helper_b: @helper_b, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(helper_b: nil, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified

    plan_occurrence.update(helper_c: @helper_c, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(helper_c: nil, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified

    plan_occurrence.update(vehicle: @vehicle, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(vehicle: @old_vehicle, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified

    plan_occurrence.update(helper_number: @helper_number + 1, plan_modification_reason: @plan_modification_reason)
    assert plan_occurrence.modified
    plan_occurrence.update(helper_number: @helper_number, plan_modification_reason: @plan_modification_reason)
    assert_not plan_occurrence.modified
  end

  test "should create plan when end date is set if in range - BUG BD64" do
    @plan.end_date = @plan.start_date + 1.week
    @plan.save
    @plan.update_plan_occurrences
    assert_equal 2, @plan.plan_occurrences.count
  end

  test "plan occurrence has_helper_numbers should be set appropriately" do
    @plan.helper_number = @helper_number
    @plan.helper_a = @helper_a
    @plan.save
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.where(has_helper_numbers: false).count
    @plan.helper_number = 1
    @plan.save
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.where(has_helper_numbers: true).count
    assert_equal 0, @plan.plan_occurrences.where(has_helper_numbers: false).count
    @plan.helper_number = 3
    @plan.save
    @plan.update_plan_occurrences
    assert_equal 3, @plan.plan_occurrences.where(has_helper_numbers: false).count
    assert_equal 0, @plan.plan_occurrences.where(has_helper_numbers: true).count
  end
end

