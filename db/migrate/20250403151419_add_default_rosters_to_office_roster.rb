class AddDefaultRostersToOfficeRoster < ActiveRecord::Migration[7.0]
  def up
    default_roster = Roster.find_or_create_by!(description: "Default")

    OfficeRoster.where(roster_id: nil).find_each do |office_roster|
      office_roster.update!(roster_id: default_roster.id)
    end
  end

  def down
    # No-op (or set roster_id to NULL if rollback is needed)
  end
end
