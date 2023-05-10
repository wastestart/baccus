class AbsenceAdjustment < ApplicationRecord
  has_person_name
  def readonly?
    true
  end  
end
