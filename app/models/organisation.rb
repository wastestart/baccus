class Organisation < ApplicationRecord
  has_paper_trail
  belongs_to :driver_employee_role, class_name: "EmployeeRole", optional: true
  belongs_to :helper_employee_role, class_name: "EmployeeRole", optional: true
  belongs_to :working_duty_type, class_name: "DutyType", optional: true
  belongs_to :trainee_employee_role, class_name: "EmployeeRole", optional: true
  belongs_to :trainee_duty_type, class_name: "DutyType", optional: true

  validates :name, presence: true
end
