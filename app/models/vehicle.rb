class Vehicle < ApplicationRecord
  has_paper_trail
  belongs_to :location
  belongs_to :route_type, optional: true
  validates :registration_no, presence: true, uniqueness: true

  delegate :description, to: :route_type, prefix: true, allow_nil: true
  delegate :name, to: :location, prefix: true, allow_nil: true

  scope :active, -> { where(active: true) }
end
