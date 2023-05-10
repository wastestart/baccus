class AddEndDateToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :employment_end_date, :date
  end
end
