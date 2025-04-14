# frozen_string_literal: true

module LocationParamsConcern
  extend ActiveSupport::Concern

  def extract_location_ids(param)
    Array(param)                         # wrap in array if not already
      .flatten                           # flatten any nested arrays
      .compact                           # remove nils
      .reject(&:blank?)                  # remove empty strings or blanks
  end
end
