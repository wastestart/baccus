class ReportParameter < ApplicationRecord
  has_paper_trail
  belongs_to :report

  acts_as_list scope: :report
end
