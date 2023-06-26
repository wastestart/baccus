# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)
Organisation.create(name: "Your Organisation Name") if Organisation.count.zero?

AdjustmentType.create(description: "Bonus") if AdjustmentType.where(description: "Bonus").count.zero?
AdjustmentType.create(description: "Deduction") if AdjustmentType.where(description: "Deduction").count.zero?

FrequencyType.create(description: "Weekly", weeks: 1) if FrequencyType.where(description: "Weekly").count.zero?
FrequencyType.create(description: "Fortnightly", weeks: 2) if FrequencyType.where(description: "Fortnightly").count.zero?

Organisation.where(build_in_advance_weeks: nil).update_all(build_in_advance_weeks: 26)

# Payroll Groups - for reporting against duty types
PayrollGroup.find_or_create_by(id: 1, description: "Absent", active: true)
PayrollGroup.find_or_create_by(id: 2, description: "Holidays", active: true)
PayrollGroup.find_or_create_by(id: 3, description: "Paid Leave", active: true)
PayrollGroup.find_or_create_by(id: 4, description: "Parental Leave", active: true)
PayrollGroup.find_or_create_by(id: 5, description: "Sick Leave - Certified", active: true)
PayrollGroup.find_or_create_by(id: 6, description: "Sick Leave - Uncertified", active: true)
PayrollGroup.find_or_create_by(id: 7, description: "Sick Leave - Work Accident", active: true)
PayrollGroup.find_or_create_by(id: 8, description: "Unpaid Leave", active: true)
PayrollGroup.find_or_create_by(id: 9, description: "Not Schedule", active: true)
PayrollGroup.find_or_create_by(id: 10, description: "Rate * 1.5", active: true)
PayrollGroup.find_or_create_by(id: 11, description: "Rate * 2", active: true)

# Holiday Request Statuses
HolidayRequestStatus.find_or_create_by(id: 1, description: "Pending", active: true)
HolidayRequestStatus.find_or_create_by(id: 2, description: "Approved", active: true)
HolidayRequestStatus.find_or_create_by(id: 3, description: "Declined", active: true)

## Reports

Report.destroy_all

Report.find_or_create_by(id: 1, title: "Monthly Payroll Report", 
                                description: "Contains payroll information for the month including hours worked and adjustments.", 
                                position: 1, active: true)

ReportParameter.find_or_create_by(report_id: 1, name: "month", label: "Month", field_type: "month", position: 1, default: "this_month")
ReportParameter.find_or_create_by(report_id: 1, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 1, name: "agency", label: "Include Agency", field_type: "include_agency", position: 3, default: "false")       

ReportSection.find_or_create_by(id:1, report_id: 1, subtitle: "Summary", position: 1,                    
                                fields: "month,working_days_in_month,name,payroll_no,location,role,daily_contract_hours,days_check,time_records_completed,days_recorded,weekdays_recorded,saturday_days_recorded,sunday_days_recorded,public_holiday_days_recorded,days_holidays,days_absent,days_paid_leave,days_parental_leave,days_certified_sick_leave,days_uncertified_sick_leave,days_work_sick_leave,days_unpaid_leave,total_absence_days,days_not_scheduled,total_weekday_hours,total_saturday_hours,total_sunday_hours,total_public_holiday_hours,total_rate_1_5_hours,total_rate_2_hours,contract_hours_days_worked,overtime_hours,total_hours,subsistence_days_count,number_of_adjustments,total_adjustments,total_bonus",
                                headers: "Month,# of Working Days,Employee Name,Payroll #,Location,Role,Daily Contract Hours,Days Check?,Time Records Complete?,# Days recorded,# Weekdays Worked,# Saturdays Worked,# Sundays Worked,# Bank Holidays Worked,# Days holidays,# Days absent,# Days paid leave,# Days parental leave,# Days sick leave certified ,# Days sick leave uncertified ,# Days sick leave work accident,# Days unpaid leave,# Total Days Absent/Sick,# Days not scheduled,Weekday Hours,Saturday Hours,Sunday Hours,Bank Holiday Hours,Special Rate Hours x1.5, Special Rate Hours x2,Contract Hours vs Days Worked,O/T,Total Hours Worked,# of Subsistence Days,# of Adjustments,Adjustment Total, Bonus Total",
                                widths: [130,130,130,130,130])

ReportSection.find_or_create_by(id: 2, report_id: 1, subtitle: "Time Logs", position: 2, previewable: true,             
                                fields: "date,day_of_week,name,payroll_no,schedule,location,role,duty,public_holiday,start_time,end_time,hours_worked",
                                headers: "Date,Day,Employee Name,Payroll #,Schedule,Location,Role,Duty,Public Holiday,Start Time,End Time,Hours Worked",
                                widths: [60,60,60,60,80,80,80,60,60,60])
                                
ReportSection.find_or_create_by(id: 3, report_id: 1, subtitle: "Adjustments", position: 3,                 
                                fields: "date,name,payroll_no,location,role,type,reason,spoke_to,amount,details",
                                headers: "Date,Employee Name,Payroll #,Location,Role,Type,Reason,Spoke To,Amount,Details",
                                widths: [60,130,60,80,80,80,60,60])          
                                
ReportSection.find_or_create_by(id: 11, report_id: 1, subtitle: "Absences", position: 4,                 
                                fields: "start_date,end_date,name,payroll_no,location,role,type,notes",
                                headers: "Start Date,End Date,Employee Name,Payroll #,Location,Role,Type,Notes",
                                widths: [60,130,60,80,80,80,60,60])                                      
                       
Report.find_or_create_by(id: 3, title: "Schedule Worksheet", 
                         description: "Schedule workseet with page per day.", 
                         position: 3, active: true)     

ReportParameter.find_or_create_by(report_id: 3, name: "date_range", label: "From/To", field_type: "date_range", position: 1, default: "today+7")      
ReportParameter.find_or_create_by(report_id: 3, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 3, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)    

ReportSection.find_or_create_by(id: 5, report_id: 3, subtitle: "Day", position: 1,                    
                                fields: "name,waste_type,vehicle,driver,helper_a,helper_b,helper_c",
                                headers: "Route, Waste, Vehicle, Driver, Helper A, Helper B, Helper C",
                                group_field: "schedule_date",
                                widths: [100,100,100,110,110,110,110])  

 
Report.find_or_create_by(id: 4, title: "Schedule Worksheet (Large)", page_size: "A3", page_layout: "portrait",
                        description: "Schedule workseet with page per day, large A3 format.", 
                        position: 4, active: true)     

ReportParameter.find_or_create_by(report_id: 4, name: "date_range", label: "From/To", field_type: "date_range", position: 1, default: "today+7")      
ReportParameter.find_or_create_by(report_id: 4, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 4, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)    

ReportSection.find_or_create_by(id: 6, report_id: 4, subtitle: "", position: 1,                    
                                fields: "name,waste_type,vehicle,driver,helper_a,helper_b,helper_c",
                                headers: "Route, Waste, Vehicle, Driver, Helper A, Helper B, Helper C",
                                group_field: "schedule_date",
                                widths: [100,100,100,110,110,110,110])                                 

Report.find_or_create_by(id: 2, title: "Weekly Worksheet", 
                         description: "Weekly view of schedules, one column per day.", 
                         position: 5, active: true)     
       
ReportParameter.find_or_create_by(report_id: 2, name: "date", label: "Start Date", field_type: "date", position: 1, default: "today")   
ReportParameter.find_or_create_by(report_id: 2, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)   
ReportParameter.find_or_create_by(report_id: 2, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)                                      
                                       
ReportSection.find_or_create_by(id: 4, report_id: 2, subtitle: "Weekly", position: 1,                    
                                fields: "day_1,day_2,day_3,day_4,day_5,day_6,day_7",
                                headers: ", , , , , , ",
                                widths: [109,109,109,109,109,109,109])          

Report.find_or_create_by(id: 5, title: "Weekly Worksheet (Large)", page_size: "A3", page_layout: "portrait", 
                         description: "Weekly view of schedules, one column per day, large A3 format.", 
                         position: 6, active: true)     
       
ReportParameter.find_or_create_by(report_id: 5, name: "date", label: "Start Date", field_type: "date", position: 1, default: "today")   
ReportParameter.find_or_create_by(report_id: 5, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)   
ReportParameter.find_or_create_by(report_id: 5, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)                                      
                                
ReportSection.find_or_create_by(id: 7, report_id: 5, subtitle: "Weekly", position: 1,                    
                                fields: "day_1,day_2,day_3,day_4,day_5,day_6,day_7",
                                headers: ", , , , , , ",
                                widths: [109,109,109,109,109,109,109])                                    

Report.find_or_create_by(id: 6, title: "Upcoming Absences", page_size: "A4", page_layout: "portrait",
                         description: "Report on absences that are upcoming with optional filter by location.", 
                         position: 12, active: true)     

ReportParameter.find_or_create_by(report_id: 6, name: "date", label: "Start", field_type: "date", position: 1, default: "today")      
ReportParameter.find_or_create_by(report_id: 6, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       

ReportSection.find_or_create_by(id: 8, report_id: 6, subtitle: "Absences", position: 1,                    
                                fields: "name,location,absence_type,start_date,end_date",
                                headers: "Employee, Location, Absence, Start, End",
                                widths: [100,100,100,110,110])     
                                

Report.find_or_create_by(id: 7, title: "Total Hours by Schedule", page_size: "A3", page_layout: "excel",
                         description: "Summary of hours worked over period grouped by schedule.", 
                         position: 7, active: true)     
        
ReportParameter.find_or_create_by(report_id: 7, name: "previous_week_date_range", label: "From/To", field_type: "previous_week_date_range", position: 1, default: "monday")      
ReportParameter.find_or_create_by(report_id: 7, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 7, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)    
        
ReportSection.find_or_create_by(id: 9, report_id: 7, subtitle: "Total Hours by Schedule", position: 1,                    
                                fields: "week_no,from_date,to_date,name,location,waste_type,route_type,total_hours,driver_hours,helper_hours,trainee_hours,agency_hours,total_schedules,total_time_logs,total_completed_time_logs,time_completed",
                                headers: "Week No, From, To, Route, Location, Waste, Type, Total Hrs, Driver Hrs, Helper Hrs, Trainee Hrs, Agency Hrs, Schedules, Time Logs, Completed Time Logs,Completed ?",
                                widths: [100,100,100,110,110,110,110])          
                                

Report.find_or_create_by(id: 8, title: "Daily Hours by Schedule", page_size: "A3", page_layout: "excel",
                                description: "Summary of hours worked for period, with one row per schedule.", 
                                position: 8, active: true)     
               
ReportParameter.find_or_create_by(report_id: 8, name: "previous_week_date_range", label: "From/To", field_type: "previous_week_date_range", position: 1, default: "monday")      
ReportParameter.find_or_create_by(report_id: 8, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 8, name: "route_type", label: "Route Type", field_type: "route_type_select", position: 3, default: nil)    
ReportParameter.find_or_create_by(report_id: 8, name: "schedule_name", label: "Schedule Name", field_type: "schedule_name", position: 3, default: nil)    
               
ReportSection.find_or_create_by(id: 10, report_id: 8, subtitle: "Daily Hours by Schedule", position: 1,                    
                                fields: "week_no,from_date,name,location,waste_type,route_type,driver_name,registration_no,total_hours,driver_hours,helper_hours,trainee_hours,agency_hours,total_time_logs,total_completed_time_logs,time_completed",
                                headers: "Week No, Date, Route, Location, Waste, Type, Driver, Vehicle, Total Hrs, Driver Hrs, Helper Hrs, Trainee Hrs, Agency Hrs, Time Logs, Completed Time Logs,Completed ?",
                                widths: [100,100,100,110,110,110,110])                                   

Report.find_or_create_by(id: 9, title: "Time Log Absence Exceptions", page_size: "A3", page_layout: "excel",
                         description: "Reporting out time logs where duty is not working, but no absence record exists of the same duty type recorded. If an absence record for another type exists then 'Other Abesence?' will be Y.", 
                         position: 9, active: true)                                     

ReportParameter.find_or_create_by(report_id: 9, name: "month", label: "Month", field_type: "month", position: 1, default: "this_month")
ReportParameter.find_or_create_by(report_id: 9, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)    

ReportSection.find_or_create_by(id: 12, report_id: 9, subtitle: "Time Log Exceptions", position: 1,                    
                                fields: "name,date,location,duty_type,hours_worked,other_absence_recorded,other_absence_type,notes",
                                headers: "Employee, Date, Location, Time Log Duty, Hours Worked, Other Absence?, Other Absence Type, Notes",
                                widths: [100,100,100,110,110,110,110])      

Report.find_or_create_by(id: 10, title: "Overlapping Time Log Entries", page_size: "A3", page_layout: "excel",
                         description: "Reporting out where an employee has overlapping time log entries. If overlapping time logs entries are found there will be two rows for the employee, one for each time log entry.", 
                         position: 10, active: true)                                     
       
ReportParameter.find_or_create_by(report_id: 10, name: "month", label: "Month", field_type: "month", position: 1, default: "this_month")
ReportParameter.find_or_create_by(report_id: 10, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)    
       
ReportSection.find_or_create_by(id: 13, report_id: 10, subtitle: "Overlapping Time Log Entries", position: 1,                    
                                fields: "name,date,location,duty_type,schedule,start_time,end_time",
                                headers: "Employee, Date, Location, Duty, Schedule, Start Time, End Time",
                                widths: [100,100,100,110,110,110,110])                                    


Report.find_or_create_by(id: 11, title: "Agency Hours", 
                         description: "Report on agency hours per employee over selected date range.", 
                         position: 2, active: true)     
       
ReportParameter.find_or_create_by(report_id: 11, name: "date_range", label: "From/To", field_type: "date_range", position: 1, default: "yesterday-7")      
ReportParameter.find_or_create_by(report_id: 11, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       

       
ReportSection.find_or_create_by(id: 14, report_id: 11, subtitle: "Hours", position: 1,                    
                                fields: "week_no,date,name,role,start_time,end_time,hours_worked,agreed_min_hours,week_total",
                                headers: "Week No, Date, Employee, Role, Start Time, End Time, Hours Worked, Agreed Min Hours, Week Total",
                                widths: [50, 100,100,100,110,110,110,110])                                  

Report.find_or_create_by(id: 12, title: "Absences vs Adjustments", 
                         description: "Report absences where an adjustment is expected. By default it shows only absences where no adjustment, to see all absences select the 'All' parameter.", 
                         position: 11, active: true)

ReportParameter.find_or_create_by(report_id: 12, name: "month", label: "Month", field_type: "month", position: 1, default: "this_month")
ReportParameter.find_or_create_by(report_id: 12, name: "location", label: "Location", field_type: "location_select", position: 2, default: nil)       
ReportParameter.find_or_create_by(report_id: 12, name: "all", label: "All", field_type: "all", position: 3, default: "false")          

ReportSection.find_or_create_by(id: 15, report_id: 12, subtitle: "Absences", position: 1,                    
                                fields: "absence_date,name,payroll_no,location,duty_type,notes,adjustment_reason,details,spoke_to,amount",
                                headers: "Date, Employee, Payroll No, Location,Absence, Notes, Adjustment Reason, Details, Spoke To, Amount",
                                widths: [100,100,100,110,110,110,110])  

# Reset Positions
Report.find(1).update(position: 1) # Monthly Payroll
Report.find(11).update(position: 2) # Agency Hours            
Report.find(3).update(position: 3) # Schedule Worksheet   
Report.find(4).update(position: 4) # Schedule Worksheet(Large)          
Report.find(2).update(position: 5) # Weekly Worksheet   
Report.find(5).update(position: 6) # Weekly Worksheet(Large)     
Report.find(7).update(position: 7) # Weekly KPI   
Report.find(8).update(position: 8) # Daily KPI
Report.find(9).update(position: 9) # Time Log Exceptions
Report.find(10).update(position: 10) # Overlapping Time
Report.find(12).update(position: 11) # Absences vs Adjustments
Report.find(6).update(position: 12) # Upcoming Absences
                                