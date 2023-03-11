SELECT schedules.id,
       schedules.date,
       schedules.driver_id as employee_id,
       'driver' AS scheduled_type
  FROM schedules
 WHERE schedules.active = TRUE AND 
       schedules.driver_id IS NOT NULL
 UNION ALL      
SELECT schedules.id,
	 schedules.date,
       schedules.helper_a_id  as employee_id,
       'helper_a' AS scheduled_type
  FROM schedules
 WHERE schedules.active = TRUE AND 
       schedules.helper_a_id IS NOT NULL 
 UNION ALL
SELECT schedules.id,
       schedules.date,
       schedules.helper_b_id  as employee_id,
       'helper_b' AS scheduled_type
  FROM schedules
 WHERE schedules.active = TRUE AND 
       schedules.helper_b_id IS NOT NULL
 UNION ALL
SELECT schedules.id,
       schedules.date,
       schedules.helper_c_id as employee_id,
       'helper_c' AS scheduled_type
  FROM schedules
 WHERE schedules.active = TRUE AND 
       schedules.helper_c_id IS NOT NULL       