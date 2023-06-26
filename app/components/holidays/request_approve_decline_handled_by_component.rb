# frozen_string_literal: true

class Holidays::RequestApproveDeclineHandledByComponent < ApplicationComponent
  attr_reader :holiday_request

  def initialize(holiday_request)
    @holiday_request = holiday_request
  end

  def label
    case @holiday_request.holiday_request_status_id
    when HolidayRequestStatus::PENDING
      ""
    when HolidayRequestStatus::APPROVED
      "Approved by #{holiday_request.handled_by&.name}"
    when HolidayRequestStatus::DECLINED
      "Declined by #{holiday_request.handled_by&.name}"
    end
  end
end
