SELECT planned_absences.*, 
       gs.absence_date,
       employees.location_id,
       employees.first_name,
       employees.last_name, 
       employees.agency,
       locations.name AS location_name,
       employee_roles.description AS employee_role,
       employees.payroll_no,
       employees.include_saturday_as_workday,
       duty_types.description AS duty_type,
       employees.employment_end_date,
       employees.timesheet_required
  FROM planned_absences  
       INNER JOIN employees
                  ON planned_absences.employee_id = employees.id
       INNER JOIN employee_roles
                  ON employees.employee_role_id = employee_roles.id
       INNER JOIN duty_types
                  ON planned_absences.duty_type_id = duty_types.id
       INNER JOIN locations 
                  ON employees.location_id = locations.id
       CROSS JOIN lateral generate_series(planned_absences.start_date, planned_absences.end_date, interval '1 day') as gs(absence_date)
 WHERE planned_absences.active = true     
    