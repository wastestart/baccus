module Schedules::HighlightHelper
  def highlight_background_class(schedule, cell)
    highlight = schedule.highlights.find { |h| h["cell"] == cell || h[:cell] == cell }
    return "" if highlight.nil?
    (highlight["highlight"] == "1") ? "bg-yellow-200" : ""
  end

  def highlight_value(schedule, cell)
    highlight = schedule.highlights.find { |h| h["cell"] == cell || h[:cell] == cell }
    return "0" if highlight.nil?
    highlight["highlight"]
  end

  def notes_value(schedule, cell)
    highlight = schedule.highlights.find { |h| h["cell"] == cell || h[:cell] == cell }
    return "" if highlight.nil?
    highlight["notes"]
  end

  def highlight_after_context(schedule, cell)
    notes = notes_value(schedule, cell)
    return "" if notes.blank?
    "after:content-['📝'] after:ml-1"
  end
end
