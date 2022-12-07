class Employee < ApplicationRecord
  belongs_to :location, optional: true
  belongs_to :employee_role, optional: true

  has_person_name
  validates :name, presence: true
end
