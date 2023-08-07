module Schedules::WeeklyHelper
  def date_class(date)
    (date == Date.today) ? "ml-1.5 flex h-8 w-8 items-center justify-center rounded-full bg-indigo-600 font-semibold text-white" : "ml-1.5 items-center justify-center font-semibold text-gray-900"
  end
end
