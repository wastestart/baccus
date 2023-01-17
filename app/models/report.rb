class Report < ApplicationRecord
  has_paper_trail
  REPORT_MONTHLY_PAYROLL = 1
  REPORT_WEEKLY_SCHEDULE = 2

  acts_as_list
  has_many :report_sections, dependent: :destroy
  has_many :report_parameters, dependent: :destroy

  def page_layout
    (orientation || "landscape").to_sym
  end

  def surpress_title 
    group_field.present? && break_on_group
  end

  def display_group_title
    group_field.present? && !break_on_group
  end  
end
