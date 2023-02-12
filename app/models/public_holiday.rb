class PublicHoliday < ApplicationRecord
  validates :description, presence: true
  validates :date, presence: true, uniqueness: true
end
