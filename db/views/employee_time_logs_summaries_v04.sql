SELECT employees.id,
	     EXTRACT(MONTH FROM time_logs.date) as time_month,
	     EXTRACT(YEAR FROM time_logs.date) as time_year,
	     SUM(time_log_entries.hours_worked) as total_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) < 6 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_weekday_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 6 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_saturday_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 7 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_sunday_hours,
       SUM(CASE WHEN public_holiday_dates.date IS NOT NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_public_holiday_hours
  FROM employees
       INNER JOIN time_log_entries 
                  ON employees.id = time_log_entries.employee_id  
       INNER JOIN time_logs
                  ON time_log_entries.time_log_id = time_logs.id
        LEFT JOIN (SELECT DISTINCT date
                     FROM public_holidays
                    WHERE active = true) AS public_holiday_dates 
                  ON time_logs.date = public_holiday_dates.date
 GROUP BY employees.id,
       EXTRACT(MONTH FROM time_logs.date),
       EXTRACT(YEAR FROM time_logs.date)  