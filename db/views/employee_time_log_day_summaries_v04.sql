SELECT time_logs.date, 
       time_log_entries.employee_id,
       CASE WHEN EXTRACT(isodow FROM time_logs.date) < 6 THEN 1 ELSE 0 END AS workday,
       CASE WHEN EXTRACT(isodow FROM time_logs.date) = 6 AND public_holiday_dates.date IS NULL THEN 1 ELSE 0 END AS saturday,
       CASE WHEN EXTRACT(isodow FROM time_logs.date) = 7 AND public_holiday_dates.date IS NULL THEN 1 ELSE 0 END AS sunday,
       CASE WHEN public_holiday_dates.date IS NOT NULL THEN 1 ELSE 0 END AS public_holiday   
  FROM time_logs
       INNER JOIN time_log_entries
	 		            ON time_logs.id = time_log_entries.time_log_id
       INNER JOIN employees 
                  ON time_log_entries.employee_id = employees.id
        LEFT JOIN (SELECT DISTINCT date
                     FROM public_holidays
                    WHERE active = true) AS public_holiday_dates 
                  ON time_logs.date = public_holiday_dates.date	 		
 WHERE time_log_entries.hours_worked > 0 AND
       (employees.employment_end_date IS NULL OR employees.employment_end_date >= time_logs.date)
 GROUP BY time_logs.date, 
       time_log_entries.employee_id,
       public_holiday_dates.date
 