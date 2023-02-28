class Vehicle < ApplicationRecord
  has_paper_trail
  belongs_to :location
  validates :registration_no, presence: true, uniqueness: true
end
