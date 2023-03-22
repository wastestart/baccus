SELECT employees.id,
       EXTRACT(MONTH FROM time_logs.date) as time_month,
       EXTRACT(YEAR FROM time_logs.date) as time_year,
       SUM(time_log_entries.hours_worked) as total_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) < 6 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_weekday_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 6 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_saturday_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 7 AND public_holiday_dates.date IS NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_sunday_hours,
       SUM(CASE WHEN public_holiday_dates.date IS NOT NULL THEN time_log_entries.hours_worked ELSE 0 END) as total_public_holiday_hours,
       -- 10,11 are constants in payroll_groups table
       SUM(CASE WHEN duty_types.id IS NOT NULL AND 10 = ANY(duty_types.payroll_groups) THEN time_log_entries.hours_worked ELSE 0 END) AS total_rate_1_5_hours,
       SUM(CASE WHEN duty_types.id IS NOT NULL AND 11 = ANY(duty_types.payroll_groups) THEN time_log_entries.hours_worked ELSE 0 END) AS total_rate_2_hours,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) < 6 AND public_holiday_dates.date IS NULL AND time_log_entries.hours_worked > 0 THEN 1 ELSE 0 END) as total_weekday_days,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 6 AND public_holiday_dates.date IS NULL AND time_log_entries.hours_worked > 0 THEN 1 ELSE 0 END) as total_saturday_days,
       SUM(CASE WHEN EXTRACT(isodow FROM time_logs.date) = 7 AND public_holiday_dates.date IS NULL AND time_log_entries.hours_worked > 0 THEN 1 ELSE 0 END) as total_sunday_days,
       SUM(CASE WHEN public_holiday_dates.date IS NOT NULL AND time_log_entries.hours_worked > 0 THEN 1 ELSE 0 END) as total_public_holiday_days
  FROM employees
       INNER JOIN time_log_entries 
                  ON employees.id = time_log_entries.employee_id  
       INNER JOIN time_logs
                  ON time_log_entries.time_log_id = time_logs.id
        LEFT JOIN duty_types
        	      ON time_log_entries.duty_type_id = duty_types.id                 
        LEFT JOIN (SELECT DISTINCT date
                     FROM public_holidays
                    WHERE active = true) AS public_holiday_dates 
                  ON time_logs.date = public_holiday_dates.date
 GROUP BY employees.id,
       EXTRACT(MONTH FROM time_logs.date),
       EXTRACT(YEAR FROM time_logs.date)