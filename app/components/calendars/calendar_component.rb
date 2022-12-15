# frozen_string_literal: true

class Calendars::CalendarComponent < ApplicationComponent
  renders_one :header, Calendars::HeaderComponent
  renders_one :large_rows, Calendars::LargeRowsComponent
  renders_one :small_rows, Calendars::SmallRowsComponent
  renders_one :small_summary, Calendars::SmallSummaryComponent  
end
