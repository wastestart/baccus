class CalendarController < ApplicationController
  before_action :authenticate_user!

  def index
    param_year = params[:date][:year].to_i if params[:date].present? 
    param_month = params[:date][:month].to_i if params[:date].present?

    @start_year = Plan.minimum(:start_date)&.year || Time.zone.today.year
    @month = param_month || Time.zone.today.month
    @year = param_year || Time.zone.today.year
    @date = Date.new(@year, @month, 1)
    @weeks = week_split
    @plan_occurrences = PlanOccurrence.where(active: true).where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last).select(:date, "COUNT(modified or NULL) as modified_count", "COUNT(id) as total_count, SUM(plan_occurrence_exceptions_count) AS exceptions_count").group(:date)
    @schedules = Schedule.where(active: true).where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last).select(:date, "COUNT(id) as total_count").group(:date)
    @time_logs = TimeLog.where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last)
  end

  private

  def week_split
    weeks = week_split_dates
    # e.g. Feb 2027
    weeks.unshift([nil, nil, nil, nil, nil, nil, nil]) if weeks.length == 4
    weeks << [] if weeks.length == 5

    # fill first week with previous month dates
    last_day_of_prior_month = (@date - 1.day)
    values_to_fill = weeks[0].count(nil)
    values_to_fill.times do |i|
      weeks[0][i] = Date.new(last_day_of_prior_month.year,last_day_of_prior_month.month, last_day_of_prior_month.day - (values_to_fill) + (i + 1))
    end

    # fill last 2 weeks with next month dates
    first_day_of_next_month = (@date + 1.month)
    second_to_last_week_values_to_fill = 7 - weeks[4].length
    second_to_last_week_values_to_fill.times do |i|
      weeks[4] << Date.new(first_day_of_next_month.year,first_day_of_next_month.month, i+1)
    end

    last_week_values_to_fill = 7 - weeks[5].length
    last_week_values_to_fill.times do |i|
      weeks[5] << Date.new(first_day_of_next_month.year,first_day_of_next_month.month, second_to_last_week_values_to_fill+ i+ 1)
    end

    weeks
  end

  def week_split_dates 
    week_split = @date.week_split
    week_split.each_with_index do |week, week_index|
      week.each_with_index do |day, day_index|
        next if day.nil?
        week_split[week_index][day_index] = Date.new(@year, @month, day)
      end
    end

    week_split 
  end  
end
