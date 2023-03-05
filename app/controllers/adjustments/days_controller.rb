class Adjustments::DaysController < ApplicationController
  before_action :authenticate_user!

  def index
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_id = params[:location_id]
    query = Adjustment.eager_load(:employee, :adjustment_reason).where(date: @date)
    query = query.where("employees.location_id = ?", location_id) if location_id.present?
    @adjustments = query.order("employees.last_name ASC, employees.first_name ASC")    
  end
end
