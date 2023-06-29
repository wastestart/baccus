class EntitlementPeriod < ApplicationRecord
  has_paper_trail
  validates :start_date, presence: true
  validates :end_date, presence: true

  def self.exportable_attributes
    super + ["description"]
  end

  def description
    "#{start_date.strftime("%d/%m/%Y")} to #{end_date.strftime("%d/%m/%Y")}"
  end

  def previous_entitlement_period
    EntitlementPeriod.where("start_date < ?", start_date).order(start_date: :desc).first
  end

  def prorate_percentage(date)
    return 100 if date.nil?
    return 100 if date < start_date

    days_in_period = (end_date - start_date).to_i + 1
    days_active = (end_date - date).to_i + 1

    ((days_active.to_d / days_in_period.to_d) * 100).to_i
  end
end
