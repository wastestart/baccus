SELECT employees.id,
	     EXTRACT(MONTH FROM time_logs.date) as time_month,
	     EXTRACT(YEAR FROM time_logs.date) as time_year,
	     SUM(time_log_entries.hours_worked) as total_hours
  FROM employees
       INNER JOIN time_log_entries 
                 ON employees.id = time_log_entries.employee_id  
       INNER JOIN time_logs
                 ON time_log_entries.time_log_id = time_logs.id
 GROUP BY employees.id,
       EXTRACT(MONTH FROM time_logs.date),
       EXTRACT(YEAR FROM time_logs.date)  