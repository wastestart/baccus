SELECT gs.absence_date, 
       planned_absences.employee_id,
       duty_types.description AS duty_type, 
       employees.first_name, 
       employees.last_name,
       employees.payroll_no,
       locations.name as location,
       planned_absences.notes,
       employees.location_id,
       adjustment_reasons.description AS adjustment_reason,
       adjustments.details,
       adjustments.spoke_to, 
       adjustments.amount,
       adjustments.id AS adjustment_id
  FROM planned_absences
       INNER JOIN employees 
                  ON planned_absences.employee_id  = employees.id
       INNER JOIN duty_types
                  ON planned_absences.duty_type_id = duty_types.id
       INNER JOIN locations 
                  ON employees.location_id = locations.id
       CROSS JOIN lateral generate_series(planned_absences.start_date, planned_absences.end_date, interval '1 day') as gs(absence_date)
        LEFT JOIN adjustments
                  ON employees.id = adjustments.employee_id AND 
                     adjustments.date = gs.absence_date
        LEFT JOIN adjustment_reasons    
                  ON adjustments.adjustment_reason_id = adjustment_reasons.id
WHERE EXTRACT(isodow FROM gs.absence_date) != 7 AND 
	    (EXTRACT(isodow FROM gs.absence_date) != 6 OR employees.include_saturday_as_workday = TRUE) AND
      planned_absences.active = TRUE AND 
      duty_types.report_missing_adjustment = TRUE