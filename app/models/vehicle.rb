class Vehicle < ApplicationRecord
  belongs_to :location
  validates :registration_no, presence: true
end
