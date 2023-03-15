class AbsenceCalendar::Row
  include ActiveModel::Model

  attr_accessor :start_date, :end_date, :slots

  def initialize(start_date, end_date, absence = nil)
    @start_date = start_date
    @end_date = end_date
    @slots = [nil,nil,nil,nil,nil,nil,nil]
    slot_in_absence?(absence) if absence
  end

  def slot(index)
    @slots[index]
  end

  def slot_in_absence?(absence)
    first_required_date = absence.start_date < start_date ? start_date : absence.start_date
    last_required_date = absence.end_date > end_date ? end_date : absence.end_date
    start_index = (first_required_date - start_date).to_i
    end_index = (last_required_date - start_date).to_i

    return false unless @slots[start_index..end_index].all? { |s| s.nil? }

    (start_index..end_index).each do |i| 
      @slots[i] = absence
    end
    true
  end
end
