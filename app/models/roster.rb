class Roster < ApplicationRecord
  has_paper_trail

  validates :description, presence: true

  has_many :office_rosters, dependent: :destroy

  acts_as_list

  # Rails doesn't need the new_roster to be saved with an ID yet. It temporarily holds the association in memory.
  # Then when new_office_roster.save! is called, Rails:
  # First saves the parent (new_roster) if it doesn't have an ID yet
  # Then saves the child (new_office_roster) with the foreign key pointing to the new parent ID
  # This is why the code works even though the save order appears to be reversed.
  def self.new_as_copy(roster)
    new_roster = roster.dup
    new_roster.position = (roster.position || 0) + 1
    new_roster.description = "#{roster.description} (Copy)"
    roster.office_rosters.each do |office_roster|
      new_office_roster = office_roster.dup
      new_office_roster.roster = new_roster
      new_office_roster.save!
    end
    new_roster.save!
    new_roster
  end
end
