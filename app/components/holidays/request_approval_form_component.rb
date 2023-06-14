# frozen_string_literal: true

class Holidays::RequestApprovalFormComponent < ApplicationComponent
  attr_reader :holiday_request, :employee_id

  def initialize(holiday_request, employee_id = nil)
    @holiday_request = holiday_request
    @employee_id = employee_id
  end
end
