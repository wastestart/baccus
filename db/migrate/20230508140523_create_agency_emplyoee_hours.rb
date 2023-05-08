class CreateAgencyEmplyoeeHours < ActiveRecord::Migration[7.0]
  def change
    create_view :agency_emplyoee_hours
  end
end
