class HolidayRequests::ApprovesController < ApplicationController
  include HolidayRequestConcern
  include EmployeeConcern
  before_action :authenticate_user!

  def edit
  end

  def update
    @holiday_request.approve
    redirect_to redirect_path
  end

  private

  def redirect_path
    if @employee
      employee_path(@employee, {tab: "requests"})
    else
      holiday_requests_path
    end
  end
end
