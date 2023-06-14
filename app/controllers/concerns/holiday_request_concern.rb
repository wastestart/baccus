
# frozen_string_literal: true

module HolidayRequestConcern
  extend ActiveSupport::Concern

  included do
    before_action :set_holiday_request
  end  

  private

  def set_holiday_request
    @holiday_request = HolidayRequest.find_by(id: params[:id])
  end
end