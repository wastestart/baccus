class EmployeeRole < ApplicationRecord
  validates :description, presence: true
end
