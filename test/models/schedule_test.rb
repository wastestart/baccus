require "test_helper"

class ScheduleTest < ActiveSupport::TestCase

  def setup
    @new_schedule = Schedule.new(date: Date.today, driver: employees(:one), helper_a: employees(:two), active: true, adhoc: true, location: locations(:one), helper_number: 1, waste_type: waste_types(:one), route_type: route_types(:one))
    @schedule = schedules(:one)

    @schedule_today = Schedule.create(date: Date.today, driver: employees(:one), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:one), route_type: route_types(:one))
    @schedule_tomorrow = Schedule.create(date: Date.today + 1.days, driver: employees(:one), helper_a: employees(:two), location: locations(:one), vehicle: vehicles(:one), adhoc: true, waste_type: waste_types(:two), route_type: route_types(:two))
 
    @planned_absence_today = PlannedAbsence.create(employee: employees(:one), start_date: Date.today, end_date: Date.today, active: true, duty_type: duty_types(:one))
    @planned_absence_today_and_tomorrow = PlannedAbsence.create(employee: employees(:two), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))
    @extra_planned_absence_today_and_tomorrow = PlannedAbsence.create(employee: employees(:five), start_date: Date.today, end_date: Date.today + 1.days, active: true, duty_type: duty_types(:one))

    @employee_one = employees(:one)
    @employee_two = employees(:two)    
    @employee_three = employees(:three)
    @employee_four = employees(:four)
    @employee_five = employees(:five)    
  end

  test "helper number between 0 and 3 inclusive" do
    assert @new_schedule.valid?
    @new_schedule.helper_number = 4
    assert_not @new_schedule.valid?
    @new_schedule.helper_number = 0
    assert @new_schedule.valid?
    @new_schedule.helper_number = 3
    assert @new_schedule.valid?
    @new_schedule.helper_number = 2
    assert @new_schedule.valid?
    @new_schedule.helper_number = 1
    assert @new_schedule.valid?
    @new_schedule.helper_number = -1
    assert_not @new_schedule.valid?
  end

  test "set has_helper_numbers correctly" do 
    @schedule.update(helper_number: 0, helper_a: nil, helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 1, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: nil, helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 0, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 1, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: nil, helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 2, helper_a: employees(:one), helper_b: employees(:two), helper_c: nil)
    assert @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: employees(:two), helper_c: nil)
    assert_not @schedule.has_helper_numbers
    @schedule.update(helper_number: 3, helper_a: employees(:one), helper_b: employees(:two), helper_c: employees(:three))
    assert @schedule.has_helper_numbers
  end

  test "schedule exceptions - set up" do
    assert @schedule_today.valid?
    assert @schedule_tomorrow.valid?
    assert @planned_absence_today.valid?
    assert @planned_absence_today_and_tomorrow.valid?
    assert @extra_planned_absence_today_and_tomorrow.valid?
    assert_equal 2, @schedule_today.schedule_exceptions.count
    assert_equal 1, @schedule_tomorrow.schedule_exceptions.count
  end

  test "schedule exceptions - creating schedule with absent staff" do
    assert_difference 'ScheduleException.count', 2 do
      Schedule.create(date: Date.today, driver: @employee_two, helper_a: @employee_one, active: true, adhoc: true, location: locations(:one), waste_type: waste_types(:one), route_type: route_types(:one))
    end
  end

  test "schedule exceptions - changing driver" do
    assert_difference 'ScheduleException.count', -1 do
      @schedule_today.update(driver: @employee_three)
    end
    assert_equal 1, @schedule_today.schedule_exceptions.count
    assert_equal 1, @schedule_tomorrow.schedule_exceptions.count
  end

  test "schedule exceptions - changing helper_a" do
    assert_difference 'ScheduleException.count', -1 do
      @schedule_today.update(helper_a: @employee_four)
    end
    assert_equal 1, @schedule_today.schedule_exceptions.count
    assert_equal 1, @schedule_tomorrow.schedule_exceptions.count
  end  

  test "schedule exceptions - changing helper_b to absent employee" do
    assert_difference 'ScheduleException.count', +1 do
      @schedule_today.update(helper_b: @employee_five)
    end
    assert_equal 3, @schedule_today.schedule_exceptions.count
  end

  test "schedule exceptions - changing helper_b to present employee" do
    assert_no_difference 'ScheduleException.count' do
      @schedule_today.update(helper_b: @employee_three)
    end
    assert_equal 2, @schedule_today.schedule_exceptions.count
    assert_equal 1, @schedule_tomorrow.schedule_exceptions.count
  end  

  test "employee on schedule" do
    assert @schedule_today.employee_on_schedule?(@employee_one)
    assert_not @schedule_today.employee_on_schedule?(@employee_three)
    assert_not @schedule_today.employee_on_schedule?(@employee_four)
    assert_not @schedule_today.employee_on_schedule?(@employee_five)

    @schedule_today.update(helper_b: @employee_three)
    assert @schedule_today.employee_on_schedule?(@employee_three)

    @schedule_today.update(helper_b: @employee_five)
    assert @schedule_today.employee_on_schedule?(@employee_five)
    assert_not @schedule_today.employee_on_schedule?(@employee_three)

    @schedule_today.update(driver: nil)
    assert_not @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_a: @employee_one)
    assert @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_a: nil)
    assert_not @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_b: @employee_one)
    assert @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_b: nil)
    assert_not @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_c: @employee_one)
    assert @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(helper_c: nil)
    assert_not @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(trainee: @employee_one)
    assert @schedule_today.employee_on_schedule?(@employee_one)
    @schedule_today.update(trainee: nil)
    assert_not @schedule_today.employee_on_schedule?(@employee_one)
  end

  test "schedule maintenace vehicles and employees" do
    assert_equal [], @schedule_today.maintenance_spare_drivers
    assert_equal [], @schedule_today.maintenance_spare_helpers
    assert_equal [], @schedule_today.maintenance_spare_vehicles
    assert_equal [], @schedule_today.maintenance_spare_employees


    schedule_maintenance = ScheduleMaintenance.create!(date: @schedule_today.date, location_id: @schedule_today.location_id)
    @schedule_today.reload
    assert_equal [], @schedule_today.maintenance_spare_drivers
    assert_equal [], @schedule_today.maintenance_spare_helpers
    assert_equal [], @schedule_today.maintenance_spare_vehicles
    assert_equal [], @schedule_today.maintenance_spare_employees

    schedule_maintenance.update(spare_drivers: [nil, 1])
    schedule_maintenance.update(spare_helpers: [2])
    schedule_maintenance.update(spare_commercial_vehicles: [nil, 3])
    schedule_maintenance.update(spare_domestic_vehicles: [4])
    @schedule_today.reload

    assert_equal [1], @schedule_today.maintenance_spare_drivers
    assert_equal [2], @schedule_today.maintenance_spare_helpers
    assert_equal [3,4], @schedule_today.maintenance_spare_vehicles
    assert_equal [2,1], @schedule_today.maintenance_spare_employees 
  end

  test "schedule has has_time_recorded?" do 
    assert_not @schedule_today.has_time_recorded?

    time_log_entry = @schedule_today.time_log_entries.first 
    time_log_entry.update!(start_time: "08:00", end_time: "16:00")

    assert @schedule_today.has_time_recorded?
  end

  test "schedule deactive remove time log entries reactivate should reinstate, should not be able deactivate if have time" do
    assert_difference 'TimeLogEntry.count', -2 do
      @schedule_today.update(active: false)
    end

    assert_difference 'TimeLogEntry.count', +2 do
      @schedule_today.update(active: true)
    end

    time_log_entry = @schedule_today.time_log_entries.first 
    time_log_entry.update!(start_time: "08:00", end_time: "16:00")
    
    assert_no_difference 'TimeLogEntry.count' do
      @schedule_today.update(active: false)
    end

    @schedule_today.active = false
    assert_equal false, @schedule_today.valid?
    assert_equal ["Active cannot be set to false when the schedule has time recorded"], @schedule_today.errors.full_messages
  end
end
