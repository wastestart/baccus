class Employees::TabsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!

  def index
    @tab = params[:tab] || "none"

    case @tab
    when "edit"
      @path = edit_employee_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_edit"
    when "edit_entitlement"
      @path = edit_employee_entitlement_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_edit_entitlement"   
    when "holidays"
      @path = employee_entitlements_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_holidays"  
    when "requests"
      @path = employee_holiday_requests_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_requests"
    when "absences"
      @path = employee_planned_absences_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_absences"
    when "times"
      @path = employee_time_log_entries_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_times"
    when "adjustments"
      @path = employee_adjustments_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_adjustments"
    else
      @path = employee_details_path(@employee)
      @target_frame = "#{helpers.dom_id(@employee)}_details"
    end
  end
end
