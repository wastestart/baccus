# frozen_string_literal: true

module DateParamsConcern
  extend ActiveSupport::Concern

  def date_from_date_id
    return nil if params[:date_id].blank?
    time_in_seconds = params[:date_id].to_i
    Time.at(time_in_seconds).to_date
  end
end
