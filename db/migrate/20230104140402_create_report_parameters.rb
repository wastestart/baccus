class CreateReportParameters < ActiveRecord::Migration[7.0]
  def change
    create_table :report_parameters do |t|
      t.references :report, null: false, foreign_key: true
      t.string :name
      t.string :label
      t.string :field_type
      t.string :lookup
      t.string :default
      t.integer :position

      t.timestamps
    end
  end
end
