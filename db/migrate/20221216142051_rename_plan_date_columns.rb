class RenamePlanDateColumns < ActiveRecord::Migration[7.0]
  def change
    rename_column :plans, :start, :start_date
    rename_column :plans, :end, :end_date
  end
end
