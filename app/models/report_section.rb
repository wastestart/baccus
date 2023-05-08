class ReportSection < ApplicationRecord
  has_paper_trail
  REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY = 1
  REPORT_SECTION_TIME_LOGS = 2
  REPORT_SECTION_ADJUSTMENTS = 3
  REPORT_SECTION_WEEKLY_SCHEDULE = 4
  REPORT_SECTION_DAILY_SCHEDULE = 5
  REPORT_SECTION_DAILY_SCHEDULE_LARGE = 6
  REPORT_SECTION_WEEKLY_SCHEDULE_LARGE = 7
  REPORT_SECTION_UPCOMING_ABSENCES = 8
  REPORT_SECTION_WEEKLY_SCHEDULE_KPI = 9
  REPORT_SECTION_DAILY_SCHEDULE_KPI = 10
  REPORT_SECTION_ABSCENCES = 11
  REPORT_SECTION_TIME_LOG_ABSENCE_EXCEPTIONS = 12
  REPORT_SECTION_OVERLAPPING_TIME_LOG_ENTRIES = 13
  REPORT_SECTION_AGENCY_HOURS = 14

  belongs_to :report

  acts_as_list scope: :report

  def run(params, preview=false)
    case id
    when ReportSection::REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY
      Reports::EmployeePayrollSummary.run(params)
    when ReportSection::REPORT_SECTION_TIME_LOGS
      Reports::EmployeeTimeLog.run(params, preview)
    when ReportSection::REPORT_SECTION_ADJUSTMENTS
      Reports::EmployeeAdjustment.run(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      Reports::WeeklySchedule.run(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      rows, @footers = Reports::DailySchedule.run(params)
      rows
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      rows, @footers = Reports::DailySchedule.run(params)
      rows 
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.run(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      Reports::Absence.run(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_weekly(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_daily(params)
    when ReportSection::REPORT_SECTION_ABSCENCES
      Reports::EmployeeAbsence.run(params)
    when ReportSection::REPORT_SECTION_TIME_LOG_ABSENCE_EXCEPTIONS
      Reports::TimeLogAbsenceException.run(params)
    when ReportSection::REPORT_SECTION_OVERLAPPING_TIME_LOG_ENTRIES
      Reports::OverlappingTimeLogEntry.run(params)
    when ReportSection::REPORT_SECTION_AGENCY_HOURS
      Reports::AgencyHour.run(params)
    end
  end

  def footers(params)
    case id
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      rows, @footers = Reports::DailySchedule.run(params) unless @footers.present?
      @footers
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      rows, @footers = Reports::DailySchedule.run(params) unless @footers.present?
      @footers
    else 
      nil
    end
  end

  def display_subtitle(params)
    case id
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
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
