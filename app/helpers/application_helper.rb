module ApplicationHelper
  require 'dotiw'

  def default_input_css 
    "disabled:bg-gray-200 relative block appearance-none rounded-md w-full border border-gray-300 px-2 py-1 text-gray-900 placeholder-gray-500 focus:z-10 focus:border-indigo-500 focus:outline-none focus:ring-indigo-500 sm:text-sm"
  end

  def staging?
    ENV.fetch("STAGING", "false") == "true"
  end

  def logo_path
    if staging?
      "calendar-time-svgrepo-com.svg"
    else
      "scheduler_logo_250_240.png"
    end
  end

  def ico_path
    if staging?
      "calendar-time-svgrepo-com.ico"
    else
      "scheduler_logo.ico"
    end
  end

  def display_date(date)
    return "" if date.nil?

    date.strftime("%d/%m/%Y")
  end

  def toggle_class(key)
    current_user.get_toggle_setting(key) ? "" : "hidden"
  end

  # if want state to be reveresed of toggle_class (i.e. hidden if true)
  def reverse_toggle_class(key)
    current_user.get_toggle_setting(key) ? "hidden" : ""
  end

  def display_time_ago_days_years(time)
    return "" if time.nil?
    distance_of_time_in_words(time, Time.zone.now, :only => [:years, :months])
  end

  def display_holiday_days(days)
    number_with_precision(days.to_d, precision: 2, strip_insignificant_zeros: true)
  end
end
