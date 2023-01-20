class ReportSection < ApplicationRecord
  has_paper_trail
  REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY = 1
  REPORT_SECTION_TIME_LOGS = 2
  REPORT_SECTION_ADJUSTMENTS = 3
  REPORT_SECTION_WEEKLY_SCHEDULE = 4
  REPORT_SECTION_DAILY_SCHEDULE = 5
  belongs_to :report

  acts_as_list scope: :report

  def run(params)
    case id
    when ReportSection::REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY
      run_monthly_payroll(params)
    when ReportSection::REPORT_SECTION_TIME_LOGS
      run_time_logs(params)
    when ReportSection::REPORT_SECTION_ADJUSTMENTS
      run_adjustments(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      run_weekly_schedule(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      run_daily_schedule(params)
    end
  end

  def surpress_title 
    group_field.present? && break_on_group
  end

  def display_group_title
    group_field.present? && !break_on_group
  end  

  private 

  def run_monthly_payroll(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    employee_payroll_summaries = []
    Employee.where(active: true).each do |employee|
      hours_summary = employee.hours_summary(param_year, param_month)
      adjustment_summary = employee.adjustment_summary(param_year, param_month)
      employee_payroll_summaries << Reports::EmployeePayrollSummary.new(id: employee.id, 
                                                                        name: employee.name, 
                                                                        payroll_no: employee.payroll_no, 
                                                                        total_hours: hours_summary&.total_hours,
                                                                        total_weekday_hours: hours_summary&.total_weekday_hours,
                                                                        total_saturday_hours: hours_summary&.total_saturday_hours,
                                                                        total_sunday_hours: hours_summary&.total_sunday_hours, 
                                                                        number_of_adjustments: adjustment_summary&.number_of_adjustments, 
                                                                        total_adjustments: adjustment_summary&.total_adjustments)
    end
    employee_payroll_summaries
  end

  def run_time_logs(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    time_logs = []
    TimeLogEntry.joins(:time_log).eager_load(:employee, :schedule, :employee_role, :duty_type).where("extract(year from time_logs.date) = ? AND extract(month from time_logs.date) = ?", param_year, param_month).order("time_logs.date").each do |time_log_entry|
      time_logs << Reports::EmployeeTimeLog.new(id: time_log_entry.id, 
                                                employee_id: time_log_entry.employee_id, 
                                                date: time_log_entry.time_log.date.strftime("%d/%m/%Y"), 
                                                day_of_week: time_log_entry.time_log.date.strftime("%A"),
                                                name: time_log_entry.employee.name, 
                                                payroll_no: time_log_entry.employee.payroll_no, 
                                                schedule: time_log_entry.schedule&.name, 
                                                role: time_log_entry.employee_role&.description, 
                                                duty: time_log_entry.duty_type&.description, 
                                                start_time: time_log_entry.start_time&.strftime("%H:%M"), 
                                                end_time: time_log_entry.end_time&.strftime("%H:%M"), 
                                                hours_worked: time_log_entry.hours_worked)
    end
    time_logs
  end

  def run_adjustments(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    adjustments = []
    Adjustment.joins(:employee).where("adjustments.amount != 0").where("extract(year from adjustments.date) = ? AND extract(month from adjustments.date) = ?", param_year, param_month).order("adjustments.date").each do |adjustment|
      adjustments << Reports::EmployeeAdjustment.new(id: adjustment.id, 
                                                     employee_id: adjustment.employee_id, 
                                                     date: adjustment.date.strftime("%d/%m/%Y"), 
                                                     name: adjustment.employee.name, 
                                                     payroll_no: adjustment.employee.payroll_no, 
                                                     type: adjustment.adjustment_reason.adjustment_type.description,
                                                     reason: adjustment.adjustment_reason.description, 
                                                     amount: adjustment.amount,
                                                     spoke_to: adjustment.spoke_to,
                                                     details: adjustment.details)
    end
    adjustments
  end

  def run_weekly_schedule(params)
    date = params[:date][:date].to_date
    rows = []
    rows << Reports::WeeklySchedule.new(id: 1, day_1: date.strftime("%A"), day_2: (date + 1).strftime("%A"), day_3: (date + 2).strftime("%A"), day_4: (date + 3).strftime("%A"), day_5: (date + 4).strftime("%A"), day_6: (date + 5).strftime("%A"), day_7: (date + 6).strftime("%A"))
    rows << Reports::WeeklySchedule.new(id: 2, day_1: date.strftime("%d"), day_2: (date + 1).strftime("%d"), day_3: (date + 2).strftime("%d"), day_4: (date + 3).strftime("%d"), day_5: (date + 4).strftime("%d"), day_6: (date + 5).strftime("%d"), day_7: (date + 6).strftime("%d"))
    rows
  end


  def run_daily_schedule(params)
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    schedules = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type])
    schedules = schedules.where(location_id: params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    schedules = schedules.where("schedules.date >= ? AND schedules.date <= ?", start_date, end_date).order(:date, :position)
    rows = []

    schedules.each do |schedule|
      waste_type = schedule.plan_occurrence.present? ? schedule.plan_occurrence.plan.waste_type.description : "Ad Hoc"
      rows << Reports::DailySchedule.new(id: 1, 
                                         schedule_date: "#{schedule.date.strftime("%A %d %B %Y")} - #{schedule.location&.name}", 
                                         name: schedule.name,
                                         vehicle: schedule.vehicle&.registration_no,
                                         driver: schedule.driver&.name,
                                         helper_a: schedule.helper_a&.name,
                                         helper_b: schedule.helper_b&.name,
                                         helper_c: schedule.helper_c&.name,
                                         waste_type: waste_type)
    end
    rows
  end
end
