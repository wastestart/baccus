class ReportSection < ApplicationRecord
  has_paper_trail
  MONTHLY_PAYROLL_SUMMARY = 1
  TIME_LOGS = 2
  ADJUSTMENTS = 3
  WEEKLY_SCHEDULE = 4
  DAILY_SCHEDULE = 5
  DAILY_SCHEDULE_LARGE = 6
  WEEKLY_SCHEDULE_LARGE = 7
  UPCOMING_ABSENCES = 8
  WEEKLY_SCHEDULE_KPI = 9
  DAILY_SCHEDULE_KPI = 10
  ABSCENCES = 11
  TIME_LOG_ABSENCE_EXCEPTIONS = 12
  OVERLAPPING_TIME_LOG_ENTRIES = 13
  AGENCY_HOURS = 14
  ABSENCES_VS_ADJUSTMENTS = 15

  belongs_to :report

  acts_as_list scope: :report

  def run(params, preview=false)
    case id
    when ReportSection::MONTHLY_PAYROLL_SUMMARY
      Reports::EmployeePayrollSummary.run(params)
    when ReportSection::TIME_LOGS
      Reports::EmployeeTimeLog.run(params, preview)
    when ReportSection::ADJUSTMENTS      
      Reports::EmployeeAdjustment.run(params)
    when ReportSection::ABSCENCES
      Reports::EmployeeAbsence.run(params)   
    when ReportSection::WEEKLY_SCHEDULE
      Reports::WeeklySchedule.run(params)
    when ReportSection::DAILY_SCHEDULE
      rows, @footers = Reports::DailySchedule.run(params)
      rows
    when ReportSection::DAILY_SCHEDULE_LARGE
      rows, @footers = Reports::DailySchedule.run(params)
      rows 
    when ReportSection::WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.run(params)
    when ReportSection::UPCOMING_ABSENCES
      Reports::Absence.run(params)
    when ReportSection::WEEKLY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_weekly(params)
    when ReportSection::DAILY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_daily(params)
    when ReportSection::TIME_LOG_ABSENCE_EXCEPTIONS
      Reports::TimeLogAbsenceException.run(params)
    when ReportSection::OVERLAPPING_TIME_LOG_ENTRIES
      Reports::OverlappingTimeLogEntry.run(params)
    when ReportSection::AGENCY_HOURS
      Reports::AgencyHour.run(params)
    when ReportSection::ABSENCES_VS_ADJUSTMENTS
      Reports::AbsenceVsAdjustment.run(params)      
    end
  end

  def footers(params)
    case id
    when ReportSection::DAILY_SCHEDULE
      rows, @footers = Reports::DailySchedule.run(params) unless @footers.present?
      @footers
    when ReportSection::DAILY_SCHEDULE_LARGE
      rows, @footers = Reports::DailySchedule.run(params) unless @footers.present?
      @footers
    else 
      nil
    end
  end

  def display_subtitle(params)
    case id
    when ReportSection::WEEKLY_SCHEDULE
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::UPCOMING_ABSENCES
      Reports::Absence.subtitle(params)
    else
      self.subtitle
    end      
  end

  def display_previewable
    self.previewable ? "(Preview Only - Showing Limited Rows)" : ""
  end

  def surpress_title 
    group_field.present? && break_on_group
  end

  def display_group_title
    group_field.present? && !break_on_group
  end
end
