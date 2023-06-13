# frozen_string_literal: true

class Holidays::RequestStatusComponent < ApplicationComponent

  def initialize(holiday_request_status_id)
    @holiday_request_status_id = holiday_request_status_id
  end

  def label
    case @holiday_request_status_id
    when pending_status
      "Pending"
    when approved_status
      "Approved"
    when declined_status
      "Declined"
    end
  end

  def background_color
    case @holiday_request_status_id
    when pending_status
      "bg-yellow-50"
    when approved_status
      "bg-green-50"
    when declined_status
      "bg-red-50"
    end
  end

  def text_color
    case @holiday_request_status_id
    when pending_status
      "text-yellow-800"
    when approved_status
      "text-green-700"
    when declined_status
      "text-red-700"
    end
  end

  def ring 
    case @holiday_request_status_id
    when pending_status
      "ring-yellow-600/20"
    when approved_status
      "ring-yellow-gren/20"
    when declined_status
      "ring-red-600/10"
    end
  end

  private 

  def pending_status
    HolidayRequestStatus::PENDING
  end

  def approved_status
    HolidayRequestStatus::APPROVED
  end

  def declined_status
    HolidayRequestStatus::DECLINED
  end
end
