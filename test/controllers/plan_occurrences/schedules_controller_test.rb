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

    @plan_three = Plan.create(name: "test plan 3",
      active: true,
      position: 3,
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

    @plan_four = Plan.create(name: "test plan 4",
      active: true,
      position: 4,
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

    assert @plan_four.valid?, @plan_four.errors.full_messages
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
    assert_difference("Schedule.count", +1) do
      post plan_occurrences_schedules_path(params: {date: Date.today, open: "true"})
    end

    assert_redirected_to schedules_path(params: {query: {date_eq: Date.today}})
    schedule = Schedule.last
    assert_equal @location, schedule.location
    assert_equal @old_vehicle, schedule.vehicle
    assert_equal plan_occurrence, schedule.plan_occurrence
    assert_equal 76, schedule.position
    assert_equal 2, schedule.helper_number
    assert_equal employees(:trainee), schedule.trainee
  end

  test "should not create schedule - restricted location" do
    @sarah.update(restricted_locations: [locations(:two).id])
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_no_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: {date: Date.today, open: "true"})
    end

    assert_redirected_to schedules_path(params: {query: {date_eq: Date.today}})
  end

  test "should create schedule - redirect plan_occurrences_path" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: {date: Date.today, open: "false"})
    end

    assert_redirected_to plan_occurrences_path(params: {query: {date_eq: Date.today}})
    schedule = Schedule.last
    assert_equal @location, schedule.location
    assert_equal @old_vehicle, schedule.vehicle
    assert_equal plan_occurrence, schedule.plan_occurrence
    assert_equal 76, schedule.position
    assert_equal 2, schedule.helper_number
    assert_equal waste_types(:one).id, schedule.waste_type_id
    assert_equal route_types(:one).id, schedule.route_type_id
  end

  test "should not create schedule not expected outlet" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_no_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: {date: Date.today, open: "true", location_id: locations(:two).id})
    end

    assert_redirected_to schedules_path(params: {query: {date_eq: Date.today}})
  end

  test "should create schedule expected outlet" do
    plan_occurrence = @plan.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence
    sign_in @sarah
    assert_difference("Schedule.count") do
      post plan_occurrences_schedules_path(params: {date: Date.today, open: "true", location_id: locations(:one).id})
    end

    assert_redirected_to schedules_path(params: {query: {date_eq: Date.today}})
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
          post plan_occurrences_schedules_path, params: {date: start_date}
        end
      end
    end

    assert_equal 2, TimeLog.where(date: start_date).count, "should have two time logs one per location"

    @plan_three.create_plan_occurrence_for_date(start_date)
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_three).count
    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_three).first
    debbie = employees(:four)
    plan_occurrence.update(trainee_id: employees(:trainee).id)
    plan_occurrence.update(helper_c_id: debbie.id)

    assert_difference("Schedule.count", 1) do
      assert_no_difference("TimeLog.count") do
        assert_difference("TimeLogEntry.count", 4) do
          post plan_occurrences_schedules_path, params: {date: start_date}
        end
      end
    end
  end

  test "should remove unused time log entry if move to another schedule" do
    sign_in @sarah
    assert_not PlanOccurrence.where(plan_id: @plan_three.id, date: @start).exists?
    assert_not PlanOccurrence.where(plan_id: @plan_four.id, date: @start).exists?

    @plan_three.create_plan_occurrence_for_date(@start)
    @plan_four.create_plan_occurrence_for_date(@start)
    @plan_three.reload
    @plan_four.reload
    plan_occurrence_three = @plan_four.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence_three
    plan_occurrence_four = @plan_three.plan_occurrences.where(date: @start).first
    assert_not_nil plan_occurrence_four

    assert_difference("Schedule.count", 3) do
      assert_difference("TimeLog.count", 2) do
        assert_difference("TimeLogEntry.count", 4) do
          post plan_occurrences_schedules_path, params: {date: @start}
        end
      end
    end

    plan_occurrence_three.reload
    plan_occurrence_four.reload
    schedule_three = plan_occurrence_three.schedule
    schedule_four = plan_occurrence_four.schedule
    assert_not_nil plan_occurrence_three.schedule
    assert_not_nil plan_occurrence_four.schedule

    jessica = employees(:three)
    debbie = employees(:four)

    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "on this schedule"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "on this schedule"

    schedule_three.update(driver_id: nil)
    assert_equal 0, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "comes off on cause not on other schedule"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "stays on cause still on schedule update does not affect this schedule"

    schedule_four.update(driver_id: nil)
    assert_equal 0, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "still off after previous update"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "stays on cause not on other schedule"

    schedule_three.update(driver_id: jessica.id)
    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "goes on cause added to this schedule"
    assert_equal 0, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "comes on cause not on other schedule"

    schedule_three.update(driver_id: debbie.id)
    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: debbie).count, "stays on cause not on another schedule"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "stays on cause not on another schedule"
    assert_equal 0, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "not affected by change"

    time_log_entry = TimeLogEntry.where(schedule: schedule_three, employee: jessica)
    time_log_entry.update(start_time: Time.now, end_time: Time.now + 1.hour)
    schedule_four.update(driver_id: jessica.id)
    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: debbie).count, "stays on cause not on another schedule"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_three, employee: jessica).count, "stays on cause time recorded"
    assert_equal 1, TimeLogEntry.where(schedule: schedule_four, employee: jessica).count, "added cause added to the schedule"
  end

  test "should create schedules NO time log entries if employee does not require time sheet" do
    Employee.update_all(timesheet_required: false)
    start_date = @start + 1.day
    sign_in @sarah
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_one).count
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_two).count
    assert_equal 0, PlanOccurrence.where(date: start_date, plan: @plan_three).count

    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_two).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)

    assert_difference("Schedule.count", 2) do
      assert_difference("TimeLog.count", 2) do
        assert_no_difference("TimeLogEntry.count") do
          post plan_occurrences_schedules_path, params: {date: start_date}
        end
      end
    end

    assert_equal 2, TimeLog.where(date: start_date).count, "should have two time logs"

    @plan_three.create_plan_occurrence_for_date(start_date)
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_three).count
    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_three).first
    debbie = employees(:four)
    plan_occurrence.update(trainee_id: employees(:trainee).id)
    plan_occurrence.update(helper_c_id: debbie.id)

    assert_difference("Schedule.count", 1) do
      assert_no_difference("TimeLog.count") do
        assert_no_difference("TimeLogEntry.count") do
          post plan_occurrences_schedules_path, params: {date: start_date}
        end
      end
    end
  end

  test "should create schedules and some time_log entries" do
    employee_two = employees(:two)
    employee_two.update(timesheet_required: false)
    employee_five = employees(:five)
    employee_five.update(timesheet_required: false)
    start_date = @start + 1.day
    sign_in @sarah
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_one).count
    assert_equal 1, PlanOccurrence.where(date: start_date, plan: @plan_two).count
    assert_equal 0, PlanOccurrence.where(date: start_date, plan: @plan_three).count

    plan_occurrence = PlanOccurrence.where(date: start_date, plan: @plan_two).first
    plan_occurrence.update(trainee_id: employees(:trainee).id)

    assert_difference("Schedule.count", 2) do
      assert_difference("TimeLog.count", 2) do
        assert_difference("TimeLogEntry.count", 6) do
          post plan_occurrences_schedules_path, params: {date: start_date}
        end
      end
    end
  end
end
