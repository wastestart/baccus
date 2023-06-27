class HolidayRequests::DeclinesController < ApplicationController
  include HolidayRequestConcern
  include EmployeeConcern
  before_action :authenticate_user!

  def edit
  end

  def update
    @holiday_request.decline(holiday_request_params[:declined_notes])
    redirect_to redirect_path
  end

  private

  def holiday_request_params
    params.require(:holiday_request).permit(:declined_notes)
  end

  def redirect_path
    if @employee
      employee_path(@employee, {tab: "requests"})
    else
      holiday_requests_path
    end
  end
end
