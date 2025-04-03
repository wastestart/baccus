class OfficeRoster < ApplicationRecord
  has_paper_trail

  belongs_to :roster
end
