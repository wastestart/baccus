class Plan < ApplicationRecord
  belongs_to :route_type
  belongs_to :waste_type
  belongs_to :location
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :frequency_type

  validates :name, presence: true
end
