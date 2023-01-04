class CreateReportSections < ActiveRecord::Migration[7.0]
  def change
    create_table :report_sections do |t|
      t.references :report, null: false, foreign_key: true
      t.string :subtitle
      t.integer :position
      t.string :fields
      t.string :headers
      t.string :group_field
      t.string :orientation
      t.boolean :break_on_group, default: true
      t.jsonb :group_footers, default: {}
      t.jsonb :group_headers, default: {} # overide the default group header
      t.integer :widths, array: true, default: []

      t.timestamps
    end
  end
end
