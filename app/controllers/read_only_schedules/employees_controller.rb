class ReadOnlySchedules::EmployeesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_employee, only: %i[ show ]

  def show
    @read_only_schedule = Schedule.find_by(id: params[:read_only_schedule_id])
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_employee
      @employee = Employee.find(params[:id])
    end
end
