class EmployeeRole < ApplicationRecord
  validates :description, presence: true, uniqueness: true
end
