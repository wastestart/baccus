# frozen_string_literal: true

class Calendars::AbsenceSummaryComponent < ApplicationComponent
  attr_reader :absences, :last_absences, :date, :column_index

  def initialize(absences, last_absences, date, column_index = 0)
    @absences = absences
    @last_absences = last_absences
    @date = date
    @column_index = column_index
  end

  def continuing_absence?(absence, index)
    return false if last_absences.nil?

    last_absence = last_absences[index]
    return false if last_absence.nil?

    last_absence.id == absence.id
  end

  def bg_color(index)
    (index % 2).zero? ? "bg-yellow-100" : "bg-yellow-200"
  end

  def borders(absence, index)
    right_border = date == absence.end_date ? "border-r" : ""
    right_border = "border-r" if column_index == 6
    left_border = continuing_absence?(absence, index) ?  "" : "border-l"
    top_border = index.zero? ? "border-t" : ""

    class_names("border-blue-300", "border-b", right_border, left_border, top_border)
  end

  def empty_cell_border(index)
    top_border = index.zero? ? "border-t" : ""
    
    next_row = absences[index + 1]
    border_bottom_color = next_row.present? ? "border-b-blue-300" : ""

    class_names("border-white", "border-b", top_border, border_bottom_color)
  end

  def absence_title(absence)
    "#{absence.employee.name} - #{absence.duty_type.description} - #{absence.start_date.strftime("%d/%m/%y")} to #{absence.end_date.strftime("%d/%m/%y")}"
  end
end
