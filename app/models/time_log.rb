class TimeLog < ApplicationRecord
  has_paper_trail
  belongs_to :location
  has_many :time_log_entries
  accepts_nested_attributes_for :time_log_entries, allow_destroy: true
  has_many :completed_time_log_entries, -> { where(complete: true) }, class_name: "TimeLogEntry"

  validates :date, presence: true

  def display_name
    date.strftime("%d/%m/%Y")
  end
end
