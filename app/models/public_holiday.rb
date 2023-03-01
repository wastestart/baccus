class PublicHoliday < ApplicationRecord
  has_paper_trail
  validates :description, presence: true
  validates :date, presence: true, uniqueness: true
end
