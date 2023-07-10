module PlanOccurrenceHelpers
  def create_plan_occurrences_with_employee(employee, date, add_days = 0)
    (0..add_days).each do |i|
      PlanOccurrence.create!(name: "Plan (#{i} - #{employee.name})", date: date + i.days, location: employee.location, driver: employee, helper_a: employee, helper_b: employee, helper_c: employee, trainee: employee, adhoc: true)
    end
  end
end
