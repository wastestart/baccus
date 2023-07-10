# frozen_string_literal: true

class Holidays::EntitlementUsageBarComponent < ApplicationComponent
  def initialize(employee_entitlement_period)
    @employee_entitlement_period = employee_entitlement_period
    set_percentages
  end

  def done_width
    "width: #{@done_percentage}%"
  end

  def booked_width
    "width: #{@booked_percentage}%"
  end

  def remaining_width
    "width: #{100 - @done_percentage - @booked_percentage}%"
  end

  private

  def set_percentages
    @done_days = @employee_entitlement_period.holidays.map { |holiday| holiday.used_days_between(@employee_entitlement_period.entitlement_period.start_date, Time.zone.today) }.sum
    @booked_days = @employee_entitlement_period.holidays.map { |holiday| holiday.used_days_between(Time.zone.today + 1.day, @employee_entitlement_period.entitlement_period.end_date) }.sum
    @remaining_days = @employee_entitlement_period.remaining_days
    @done_percentage = (@employee_entitlement_period.annual_holiday_entitlement > 0) ? (@done_days / @employee_entitlement_period.annual_holiday_entitlement * 100).round : 0
    @booked_percentage = (@employee_entitlement_period.annual_holiday_entitlement > 0) ? (@booked_days / @employee_entitlement_period.annual_holiday_entitlement * 100).round : 0
  end
end
