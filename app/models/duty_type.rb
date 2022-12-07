class DutyType < ApplicationRecord
  validates :description, presence: true, uniqueness: true
end
