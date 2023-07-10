# Job Designed to run nightly to update certain records if the employee end date has passed.
# Update the active flag to false if employee end date is less than today.
# Update the plan occurrences to remove employee if end date is less than plan occurrence date
# Update the plan templates to remove employee if the employee end date is less than today.
# Update the schedule occurrences to remove employee if the employee end date is less than schedule occurrence date.
# Update the time log entries to remove employee if the employee end date is less than time log entry date.

# on zsh shell need to escape the [ ] with \[ \]

desc "Check for employees who have employment_end_date and clean up the other records."
task nightly_employee_end_date_update: :environment do |_t, args|
  # Update the active flag to false if employee end date is less than today.
  Employee.where(active: true).where.not(employment_end_date: nil).each do |employee|
    if employee.employment_end_date < Time.zone.today
      employee.update!(active: false)
    end
  end

  # Update the plan occurrences to remove employee if end date is less than plan occurrence date
  PlanOccurrence.joins(:driver).where("plan_occurrences.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |plan_occurrence|
    if plan_occurrence.driver.employment_end_date < plan_occurrence.date
      plan_occurrence.update(driver_id: nil)
    end
  end
  PlanOccurrence.joins(:helper_a).where("plan_occurrences.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |plan_occurrence|
    if plan_occurrence.helper_a.employment_end_date < plan_occurrence.date
      plan_occurrence.update(helper_a_id: nil)
    end
  end
  PlanOccurrence.joins(:helper_b).where("plan_occurrences.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |plan_occurrence|
    if plan_occurrence.helper_b.employment_end_date < plan_occurrence.date
      plan_occurrence.update(helper_b_id: nil)
    end
  end
  PlanOccurrence.joins(:helper_c).where("plan_occurrences.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |plan_occurrence|
    if plan_occurrence.helper_c.employment_end_date < plan_occurrence.date
      plan_occurrence.update(helper_c_id: nil)
    end
  end
  PlanOccurrence.joins(:trainee).where("plan_occurrences.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |plan_occurrence|
    if plan_occurrence.trainee.employment_end_date < plan_occurrence.date
      plan_occurrence.update(trainee_id: nil)
    end
  end

  # Update the plan templates to remove employee if the employee end date is less than today.
  Plan.joins(:driver).where("employees.employment_end_date IS NOT NULL").each do |plan|
    if plan.driver.employment_end_date < Time.zone.today
      plan.update(driver_id: nil)
    end
  end
  Plan.joins(:helper_a).where("employees.employment_end_date IS NOT NULL").each do |plan|
    if plan.helper_a.employment_end_date < Time.zone.today
      plan.update(helper_a_id: nil)
    end
  end
  Plan.joins(:helper_b).where("employees.employment_end_date IS NOT NULL").each do |plan|
    if plan.helper_b.employment_end_date < Time.zone.today
      plan.update(helper_b_id: nil)
    end
  end
  Plan.joins(:helper_c).where("employees.employment_end_date IS NOT NULL").each do |plan|
    if plan.helper_c.employment_end_date < Time.zone.today
      plan.update(helper_c_id: nil)
    end
  end

  # Update the schedule occurrences to remove employee if the employee end date is less than schedule occurrence date.
  Schedule.joins(:driver).where("schedules.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |schedule|
    if schedule.driver.employment_end_date < schedule.date
      schedule.update(driver_id: nil)
    end
  end
  Schedule.joins(:helper_a).where("schedules.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |schedule|
    if schedule.helper_a.employment_end_date < schedule.date
      schedule.update(helper_a_id: nil)
    end
  end
  Schedule.joins(:helper_b).where("schedules.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |schedule|
    if schedule.helper_b.employment_end_date < schedule.date
      schedule.update(helper_b_id: nil)
    end
  end
  Schedule.joins(:helper_c).where("schedules.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |schedule|
    if schedule.helper_c.employment_end_date < schedule.date
      schedule.update(helper_c_id: nil)
    end
  end
  Schedule.joins(:trainee).where("schedules.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |schedule|
    if schedule.trainee.employment_end_date < schedule.date
      schedule.update(trainee_id: nil)
    end
  end

  # Update the time log entries to remove employee if the employee end date is less than time log entry date.
  TimeLogEntry.joins(:time_log, :employee).where("time_logs.date >= ?", Time.zone.today).where("employees.employment_end_date IS NOT NULL").each do |time_log_entry|
    if time_log_entry.employee.employment_end_date < time_log_entry.time_log.date
      time_log_entry.destroy
    end
  end
end
