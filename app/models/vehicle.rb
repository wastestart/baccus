class Vehicle < ApplicationRecord
  has_paper_trail
  belongs_to :location
  validates :registration_no, presence: true, uniqueness: true

  delegate :name, to: :location, prefix: true, allow_nil: true

  scope :active, -> { where(active: true) }

  def restricted_route_type_descriptions
    RouteType.where(id: restricted_route_types).pluck(:description).join(", ")
  end
end
