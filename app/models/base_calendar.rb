class BaseCalendar
  attr_accessor :first_day_of_month, :year, :month, :week_split, :location_id, :public_holidays, :restricted_locations

  def initialize(year, month, location_id: nil, restricted_locations: [])
    @year = year
    @month = month
    @first_day_of_month = Date.new(year, month, 1)
    @week_split = weeks
    @location_id = location_id
    @public_holidays = PublicHoliday.where("date >= ? AND date <= ?", first_date, last_date).where(active: true)
    @restricted_locations = restricted_locations
  end

  def first_date
    @week_split[0][0]
  end

  def last_date
    @week_split[5][6]
  end

  def week_split_index(date)
    week_index = @week_split.index { |week| week.include?(date) }
    day_index = @week_split[week_index].index(date) if week_index.present?
    [week_index, day_index]
  end

  def earliest_year
    @earliest_year ||= Plan.minimum(:start_date)&.year || Time.zone.today.year
  end

  private

  def weeks
    return nil if first_day_of_month.nil?

    weeks = week_split_dates
    # e.g. Feb 2027
    weeks.unshift([nil, nil, nil, nil, nil, nil, nil]) if weeks.length == 4
    weeks << [] if weeks.length == 5

    # fill first week with previous month dates
    last_day_of_prior_month = (first_day_of_month - 1.day)
    values_to_fill = weeks[0].count(nil)
    values_to_fill.times do |i|
      weeks[0][i] = Date.new(last_day_of_prior_month.year, last_day_of_prior_month.month, last_day_of_prior_month.day - values_to_fill + i + 1)
    end

    # fill last 2 weeks with next month dates
    first_day_of_next_month = (first_day_of_month + 1.month)
    second_to_last_week_values_to_fill = 7 - weeks[4].length
    second_to_last_week_values_to_fill.times do |i|
      weeks[4] << Date.new(first_day_of_next_month.year, first_day_of_next_month.month, i + 1)
    end

    last_week_values_to_fill = 7 - weeks[5].length
    last_week_values_to_fill.times do |i|
      weeks[5] << Date.new(first_day_of_next_month.year, first_day_of_next_month.month, second_to_last_week_values_to_fill + i + 1)
    end

    weeks
  end

  def week_split_dates
    week_split = first_day_of_month.week_split
    week_split.each_with_index do |week, week_index|
      week.each_with_index do |day, day_index|
        next if day.nil?
        week_split[week_index][day_index] = Date.new(year, month, day)
      end
    end

    week_split
  end
end
