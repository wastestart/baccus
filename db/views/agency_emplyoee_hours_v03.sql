SELECT time_logs.date,
	     time_log_entries.employee_id,
       min(time_log_entries.start_time) AS start_time, 
       max(time_log_entries.end_time) AS end_time, 
       SUM(time_log_entries.hours_worked) AS hours_worked,
       CASE WHEN SUM(time_log_entries.hours_worked)< employees.default_hours THEN employees.default_hours ELSE NULL END AS agreed_min_hours,
       employees.first_name,
       employees.last_name, 
       employees.location_id,
       employee_roles.description AS role      
  FROM time_logs 
       INNER JOIN time_log_entries
                  ON time_logs.id = time_log_entries.time_log_id 
       INNER JOIN employees 
                  ON time_log_entries.employee_id = employees.id
        LEFT JOIN employee_roles 
                  ON time_log_entries.employee_role_id = employee_roles.id
WHERE employees.agency = TRUE AND 
      time_log_entries.hours_worked  IS NOT NULL
GROUP BY time_logs.date,
      time_log_entries.employee_id,
      employees.default_hours,
      employees.first_name,
      employees.last_name, 
      employees.location_id,
      employee_roles.description      