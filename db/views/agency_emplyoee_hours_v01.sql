SELECT time_logs.date,
	     time_log_entries.employee_id,
       time_log_entries.start_time, 
       time_log_entries.end_time, 
       time_log_entries.hours_worked,
       CASE WHEN time_log_entries.hours_worked < employees.default_hours THEN employees.default_hours ELSE NULL END AS agreed_min_hours,
       employees.first_name,
       employees.last_name,
       employees.location_id
  FROM time_logs 
       INNER JOIN time_log_entries
                  ON time_logs.id = time_log_entries.time_log_id 
       INNER JOIN employees 
                  ON time_log_entries.employee_id = employees.id 
WHERE employees.agency = TRUE AND 
      time_log_entries.hours_worked  IS NOT NULL