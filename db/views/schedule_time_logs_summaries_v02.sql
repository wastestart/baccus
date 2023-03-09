select schedules.id,
       date, 
       date_part('week', date) as week_no,
       schedules.name,
       locations.name as location, 
       drivers.first_name as driver_first_name,
       drivers.last_name as driver_last_name,
       route_types.description as route_type,
       waste_types.description as waste_type, 
       vehicles.registration_no as vehicle_registration,  
       count(time_log_entries.id) as time_log_entry_records,
       SUM(coalesce(time_log_entries.hours_worked,0)) as total_hours,
       SUM(case when time_log_entries.employee_role_id = organisations.driver_employee_role_id then coalesce(time_log_entries.hours_worked,0) else 0 end) as driver_hours,
       SUM(case when time_log_entries.employee_role_id = organisations.helper_employee_role_id then coalesce(time_log_entries.hours_worked,0) else 0 end) as helper_hours,
       SUM(case when time_log_entries.employee_role_id = organisations.trainee_employee_role_id then coalesce(time_log_entries.hours_worked,0) else 0 end) as trainee_hours, 
       SUM(case when employees.agency = true then coalesce(time_log_entries.hours_worked,0) else 0 end) as agency_hours,
       COUNT(time_log_entries.id) as time_log_entries_count,
       SUM(case when time_log_entries.complete = true then 1 else 0 end) as completed_time_log_entries,
       case when COUNT(time_log_entries.id) = SUM(case when time_log_entries.complete = true then 1 else 0 end) then 1 else 0 end as completed_schedule,
	     schedules.location_id, 
	     schedules.route_type_id,
	     schedules.waste_type_id,
       schedules.driver_id,
       schedules.vehicle_id
  from schedules
       inner join locations 
                  on schedules.location_id = locations.id 
       inner join route_types 
                  on schedules.route_type_id = route_types.id
       inner join waste_types 
                  on schedules.waste_type_id = waste_types.id
        left join time_log_entries
                  on schedules.id = time_log_entries.schedule_id
        left join employees
                  on time_log_entries.employee_id = employees.id
        left join employees drivers 
                  on schedules.driver_id = drivers.id
        left join vehicles 
                  on schedules.vehicle_id = vehicles.id
       cross join organisations
 where schedules.active = true            
 group by date, 
       schedules.id,
       schedules.name,
       locations.name, 
       route_types.description,
       waste_types.description,
       schedules.location_id, 
       schedules.route_type_id,
       schedules.waste_type_id,
       schedules.driver_id,
       schedules.vehicle_id,
       vehicles.registration_no,      
       drivers.first_name,
       drivers.last_name
 order by date