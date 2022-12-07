class CreateEmployees < ActiveRecord::Migration[7.0]
  def change
    create_table :employees do |t|
      t.string :first_name
      t.string :last_name
      t.string :payroll_no
      t.string :tel_no
      t.string :mobile_no
      t.string :email
      t.references :location, null: true, foreign_key: true
      t.references :employee_role, null: true, foreign_key: true
      t.boolean :agency, default: false
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
