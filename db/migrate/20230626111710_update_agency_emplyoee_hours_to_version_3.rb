class UpdateAgencyEmplyoeeHoursToVersion3 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :agency_emplyoee_hours, version: 3, revert_to_version: 2
  end
end
