class ReportParameter < ApplicationRecord
  belongs_to :report

  acts_as_list scope: :report
end
