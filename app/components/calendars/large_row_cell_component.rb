# frozen_string_literal: true

class Calendars::LargeRowCellComponent < ApplicationComponent
  attr_reader :date, :display_month, :header_text

  def initialize(date:, display_month:, header_text: nil)
    @date = date
    @display_month = display_month
    @header_text = header_text
  end

  def background_class
    bg_color =  date.month == display_month ? "bg-white " : "bg-gray-50"

    class_names("relative py-2 px-3 border-b-2 border-gray-400", bg_color)
  end

  def date_class 
    date == Time.zone.today ? "flex h-6 w-6 items-center justify-center rounded-full bg-indigo-600 font-semibold text-white" : ""
  end

  def day
    date.day
  end
end
