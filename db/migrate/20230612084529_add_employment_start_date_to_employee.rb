class AddEmploymentStartDateToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :employment_start_date, :date
  end
end
