require "test_helper"

class BatchSchedulesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @start = Date.today
    @sarah = users(:sarah)
    @plan_1 = Plan.create(name: "test plan 1", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: locations(:one), vehicle: vehicles(:one), start_date: @start, position: 76, helper_number: 2)
    @plan_2 = Plan.create(name: "test plan 2", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:two), location: locations(:one), vehicle: vehicles(:one), start_date: @start, position: 75, helper_number: 2)
    @plan_3 = Plan.create(name: "test plan 3", active: true, frequency_type: frequency_types(:one), waste_type: waste_types(:one), route_type: route_types(:one), location: locations(:two), vehicle: vehicles(:one), start_date: @start, position: 75, helper_number: 2)

    @plan_1.update_plan_occurrences
    @plan_2.update_plan_occurrences
    @plan_3.update_plan_occurrences

    @plan_occurrence_1 = PlanOccurrence.find_by(plan_id: @plan_1.id, date: @start)
    @plan_occurrence_2 = PlanOccurrence.find_by(plan_id: @plan_2.id, date: @start)
    @plan_occurrence_3 = PlanOccurrence.find_by(plan_id: @plan_3.id, date: @start)

    CreateSchedulesFromPlanOccurrencesJob.perform_now(@start)

    @schedule_1 = Schedule.find_by(plan_occurrence_id: @plan_occurrence_1.id, date: @start)
    @schedule_2 = Schedule.find_by(plan_occurrence_id: @plan_occurrence_2.id, date: @start)
    @schedule_3 = Schedule.find_by(plan_occurrence_id: @plan_occurrence_3.id, date: @start)
    @schedule_4 = Schedule.create(name: "Adhoc Test Schedule1", date: @start, location: locations(:one), route_type: route_types(:one), waste_type: waste_types(:one), position: 200, active: true, adhoc: true)
  end

  test "should get edit" do
    sign_in @sarah
    get edit_batch_schedule_path(params: {date: @start, location_id: nil, route_type_id: nil})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 4, schedules.count

    get edit_batch_schedule_path(params: {date: @start, location_id: locations(:one).id, route_type_id: nil})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 3, schedules.count

    get edit_batch_schedule_path(params: {date: @start, location_id: nil, route_type_id: route_types(:one).id})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 3, schedules.count

    get edit_batch_schedule_path(params: {date: @start, location_id: locations(:one).id, route_type_id: route_types(:one).id})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 2, schedules.count

    get edit_batch_schedule_path(params: {date: @start, location_id: locations(:two).id, route_type_id: route_types(:one).id})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 1, schedules.count

    get edit_batch_schedule_path(params: {date: @start, location_id: locations(:two).id, route_type_id: route_types(:two).id})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 0, schedules.count

    @sarah.update(restricted_locations: [locations(:one).id])
    get edit_batch_schedule_path(params: {date: @start, location_id: nil, route_type_id: nil})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 3, schedules.count
  end

  test "should get edit with selected schedule tab" do
    sign_in @sarah
    user_schedule_tabs = change_user_to_use_schedule_tabs(@sarah)
    get edit_batch_schedule_path(params: {date: @start, location_id: user_schedule_tabs[0].schedule_tab.location_ids, route_type_id: user_schedule_tabs[0].schedule_tab.route_type_ids, tab: user_schedule_tabs[0].id})
    assert_response :success
    assert_select "a[href=?]", schedules_path(params: {query: {date_eq: @start}, tab: user_schedule_tabs[0].id})
    schedules = assigns(:schedules)
    assert_equal 2, schedules.count
  end

  test "should get new" do
    sign_in @sarah
    get new_batch_schedule_path(params: {date: @start, location_id: nil})
    assert_response :success
    location_id = assigns(:location_id)
    assert_nil location_id
    start_date = assigns(:start_date)
    assert_equal @start, start_date
    end_date = assigns(:end_date)
    assert_equal @start + 1.weeks, end_date

    get new_batch_schedule_path(params: {date: @start, end_date: @start, location_id: nil, open: "plan_occurrences"})
    assert_response :success
    location_id = assigns(:location_id)
    assert_nil location_id
    start_date = assigns(:start_date)
    assert_equal @start, start_date
    end_date = assigns(:end_date)
    assert_equal @start, end_date
    open = assigns(:open)
    assert_equal "plan_occurrences", open
  end

  test "should enqueue jobs to create schedules" do
    # the create should create first date straight away remove these created in set up for other tests
    assert_difference("Schedule.count", -2) do
      @schedule_1.destroy
      @schedule_2.destroy
    end
    sign_in @sarah
    location = locations(:one)
    start = @start

    assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 1.days, location.id.to_s, nil]) do
      assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 2.days, location.id.to_s, nil]) do
        assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 3.days, location.id.to_s, nil]) do
          assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 4.days, location.id.to_s, nil]) do
            assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 5.days, location.id.to_s, nil]) do
              assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 6.days, location.id.to_s, nil]) do
                assert_difference("Schedule.count", 2) do
                  post batch_schedule_path(params: {new_batch_schedule: {start_date: start, end_date: start + 1.weeks, location_id: location.id}})
                end
              end
            end
          end
        end
      end
    end
  end

  test "should enqueue jobs to create schedules - route type restricted" do
    # the create should create first date straight away remove these created in set up for other tests
    assert_difference("Schedule.count", -2) do
      @schedule_1.destroy
      @schedule_2.destroy
    end
    sign_in @sarah
    location = locations(:one)
    start = @start

    assert_enqueued_with(job: CreateSchedulesFromPlanOccurrencesJob, args: [start + 1.days, location.id.to_s, route_types(:one).id.to_s]) do
      assert_difference("Schedule.count", 1) do
        post batch_schedule_path(params: {new_batch_schedule: {start_date: start, end_date: start + 1.days, location_id: location.id, route_type_id: route_types(:one).id}})
      end
    end

    assert_difference("Schedule.count", 1) do
      post batch_schedule_path(params: {new_batch_schedule: {start_date: start, end_date: start, location_id: location.id, route_type_id: route_types(:two).id}})
    end
  end

  test "should enqueue jobs to create schedules - route type restricted -all" do
    # the create should create first date straight away remove these created in set up for other tests
    assert_difference("Schedule.count", -2) do
      @schedule_1.destroy
      @schedule_2.destroy
    end
    sign_in @sarah
    location = locations(:one)
    route_type_ids = [route_types(:one).id, route_types(:two).id]

    assert_difference("Schedule.count", 2) do
      CreateSchedulesFromPlanOccurrencesJob.perform_now(@start, location.id, route_type_ids)
    end
  end
end
