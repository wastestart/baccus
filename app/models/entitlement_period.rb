class EntitlementPeriod < ApplicationRecord
  has_paper_trail
  validates :start_date, presence: true
  validates :end_date, presence: true

  def description 
    "#{self.start_date.strftime('%d/%m/%Y')} to #{self.end_date.strftime('%d/%m/%Y')}"
  end
end
