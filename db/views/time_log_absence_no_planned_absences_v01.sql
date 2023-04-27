SELECT time_logs.date,
       duty_types.description as duty_type,
       employees.first_name,
       employees.last_name,
       time_log_entries.hours_worked,
       locations.name as location,
       CASE WHEN other_absences.id IS NULL THEN 'N' ELSE 'Y' END AS other_absence_recorded,
       locations.id as location_id,
       time_log_entries.employee_id,
       time_log_entries.duty_type_id
  FROM time_log_entries
       INNER JOIN time_logs
                  ON time_log_entries.time_log_id = time_logs.id
       INNER JOIN duty_types
                  on time_log_entries.duty_type_id = duty_types.id
       INNER JOIN employees
                  ON time_log_entries.employee_id = employees.id
       INNER JOIN locations
                  ON employees.location_id = locations.id
        LEFT JOIN planned_absences
                  ON time_log_entries.employee_id = planned_absences.employee_id AND
                     time_log_entries.duty_type_id = planned_absences.duty_type_id AND
                     planned_absences.start_date <= time_logs.date AND
                     planned_absences.end_date >= time_logs.date AND
                     planned_absences.active = true
        LEFT JOIN planned_absences other_absences
                  ON time_log_entries.employee_id = other_absences.employee_id AND
                     --time_log_entries.duty_type_id = planned_absences.duty_type_id AND
                     other_absences.start_date <= time_logs.date AND
                     other_absences.end_date >= time_logs.date AND
                     other_absences.active = true
 WHERE time_log_entries.duty_type_id IN (SELECT id FROM duty_types WHERE working = false) AND
       planned_absences.id IS NULL
 ORDER BY employees.last_name, time_logs.date