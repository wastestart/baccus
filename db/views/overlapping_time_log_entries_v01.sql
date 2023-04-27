SELECT time_logs.date,
       employees.first_name,
       employees.last_name,
       locations.name as location,
       schedules.name as schedule,
       duty_types.description as duty_type,
       time_log_entries_outer.start_time::time as start_time,
       time_log_entries_outer.end_time::time as end_time,
       locations.id as location_id,
       employees.id as employee_id
  FROM time_log_entries time_log_entries_outer
       INNER JOIN time_logs
                  ON time_log_entries_outer.time_log_id = time_logs.id
       INNER JOIN employees
                  ON time_log_entries_outer.employee_id = employees.id
        LEFT JOIN schedules
                  ON time_log_entries_outer.schedule_id = schedules.id
       INNER JOIN locations
                  ON employees.location_id = locations.id
        LEFT JOIN duty_types
                  ON time_log_entries_outer.duty_type_id = duty_types.id
where exists (select 1
              from time_log_entries time_log_entries_inner
              where numrange(EXTRACT(EPOCH FROM time_log_entries_inner.start_time::time ),  EXTRACT(EPOCH FROM time_log_entries_inner.end_time::time)-1, '[]') && numrange(EXTRACT(EPOCH FROM time_log_entries_outer.start_time::time ),  EXTRACT(EPOCH FROM time_log_entries_outer.end_time::time)-1, '[]')
                and time_log_entries_inner.employee_id = time_log_entries_outer.employee_id
                and time_log_entries_inner.time_log_id = time_log_entries_outer.time_log_id
                and time_log_entries_inner.id <> time_log_entries_outer.id
                and time_log_entries_inner.start_time is not null and
                    time_log_entries_inner.end_time is not null and
                    EXTRACT(EPOCH FROM time_log_entries_inner.start_time::time ) <>  EXTRACT(EPOCH FROM time_log_entries_inner.end_time::time)
              )
      and time_log_entries_outer.start_time is not null and
          time_log_entries_outer.end_time is not null and
          EXTRACT(EPOCH FROM time_log_entries_outer.start_time::time ) <>  EXTRACT(EPOCH FROM time_log_entries_outer.end_time::time)
order by time_log_entries_outer.time_log_id, time_log_entries_outer.employee_id, time_log_entries_outer.start_time