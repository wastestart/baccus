
# frozen_string_literal: true

module HolidayEnabledFlipperConcern
  extend ActiveSupport::Concern

  included do
    before_action :check_flipper_enabled
  end  

  private

  def check_flipper_enabled
    unless Flipper.enabled?(:holiday_functionality, current_user)
      redirect_to root_path, notice: "You are not authorized to access this page."
    end
  end
end