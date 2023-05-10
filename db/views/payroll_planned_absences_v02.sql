SELECT planned_absences.id,
	     planned_absences.employee_id,
	     planned_absences.duty_type_id,
	     planned_absences.start_date,
	     planned_absences.end_date, 
	     planned_absences.notes, 
	     planned_absences.active,
       COALESCE((1 = ANY(duty_types.payroll_groups)),FALSE) AS absent_payroll_group,
       COALESCE((2 = ANY(duty_types.payroll_groups)),FALSE) AS holiday_payroll_group,
       COALESCE((3 = ANY(duty_types.payroll_groups)),FALSE) AS paid_leave_payroll_group,
       COALESCE((4 = ANY(duty_types.payroll_groups)),FALSE) AS parental_leave_payroll_group,
       COALESCE((5 = ANY(duty_types.payroll_groups)),FALSE) AS sick_certified_payroll_group,
       COALESCE((6 = ANY(duty_types.payroll_groups)),FALSE) AS sick_uncertified_payroll_group,
       COALESCE((7 = ANY(duty_types.payroll_groups)),FALSE) AS sick_work_payroll_group,
       COALESCE((8 = ANY(duty_types.payroll_groups)),FALSE) AS unpaid_leave_payroll_group,
       COALESCE((9 = ANY(duty_types.payroll_groups)),FALSE) AS not_scheduled_payroll_group
  FROM planned_absences
       INNER JOIN duty_types 
                  ON planned_absences.duty_type_id = duty_types.id
       INNER JOIN employees 
                  ON planned_absences.employee_id = employees.id  
 WHERE (employees.employment_end_date IS NULL OR employees.employment_end_date >= planned_absences.start_date)
