class CalendarController < ApplicationController
  before_action :authenticate_user!
  before_action :set_filter_ids, only: [:index]

  def index
    @start_year = Plan.minimum(:start_date)&.year || Time.zone.today.year
    @month = @param_month || Time.zone.today.month
    @year = @param_year || Time.zone.today.year
    @date = Date.new(@year, @month, 1)
    @weeks = week_split
    query_plan_occurrences = PlanOccurrence.where(active: true)
    query_plan_occurrences = query_plan_occurrences.where(location: @location_id) if @location_id.present? && @location_id != 0
    query_schedule = Schedule.where(active: true)
    query_schedule = query_schedule.where(location: @location_id) if @location_id.present? && @location_id != 0
    query_time_log = TimeLog
    query_time_log = query_time_log.where(location: @location_id) if @location_id.present? && @location_id != 0

    @plan_occurrences = query_plan_occurrences.where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last).select(:date, "COUNT(modified or NULL) as modified_count", "COUNT(id) as total_count, COUNT(driver_id) AS driver_count, COUNT(vehicle_id) AS vehicle_count, SUM(CASE WHEN has_helper_numbers THEN 0 ELSE 1 END) AS helper_exception_count, SUM(plan_occurrence_exceptions_count) AS exceptions_count").group(:date)
    @schedules = query_schedule.where(active: true).where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last).select(:date, "COUNT(id) as total_count, COUNT(driver_id) AS driver_count, COUNT(vehicle_id) AS vehicle_count, SUM(CASE WHEN has_helper_numbers THEN 0 ELSE 1 END) AS helper_exception_count, SUM(schedule_exceptions_count) AS exceptions_count").group(:date)
    @time_logs = query_time_log.where("date >= ? AND date <= ?", @weeks[0].first,  @weeks[5].last)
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

  def set_filter_ids 
    key = search_hash_key("location_id")
    year_key = search_hash_key("year")
    month_key = search_hash_key("month")

    @location_id = if params.has_key?(:location_id)
                        params[:location_id].to_i 
                   else
                        current_user.index_searches[key].to_i
                   end 
    current_user.index_searches.update(key =>  @location_id)

    @param_year = params[:date][:year].to_i if params[:date].present? 
    @param_month = params[:date][:month].to_i if params[:date].present?
    @param_year = current_user.index_searches[year_key].to_i if @param_year.nil? && current_user.index_searches[year_key].present?
    @param_month = current_user.index_searches[month_key].to_i if @param_month.nil? && current_user.index_searches[month_key].present?
    current_user.index_searches.update(year_key =>  @param_year) if @param_year.present?
    current_user.index_searches.update(month_key =>  @param_month) if @param_month.present?    
  end
end
