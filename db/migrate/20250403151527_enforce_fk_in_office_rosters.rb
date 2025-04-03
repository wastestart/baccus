class EnforceFkInOfficeRosters < ActiveRecord::Migration[7.0]
  def change
    change_column_null :office_rosters, :roster_id, false
  end
end
