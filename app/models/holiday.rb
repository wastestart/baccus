class Holiday < PlannedAbsence
  default_scope { joins(:duty_type).where("duty_types.holiday_entitlement = TRUE") }

  scope :active, -> { where(active: true) }


  def used_days_between(between_period_start_date, between_period_end_date)
    period_start_date = [self.start_date, between_period_start_date].max.to_date
    period_end_date = [self.end_date, between_period_end_date].min.to_date

    if self.active?
      ((period_start_date..period_end_date).count { |d| (1..self.employee.workdays_in_week).include?(d.wday) }) - half_days_in_absence_period(period_start_date, period_end_date)
    else
      0
    end
  end
end