module EndAfterStartValidator
  extend ActiveSupport::Concern

  included do
    validate :end_after_start
  end

  private

    def end_after_start
      return if end_date.blank? || start_date.blank?

      errors.add(:end_date, "must be after the start date") if end_date < start_date
    end
end