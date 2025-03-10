class CreateUserScheduleTabs < ActiveRecord::Migration[7.0]
  def change
    create_table :user_schedule_tabs do |t|
      t.references :user, null: false, foreign_key: true
      t.references :schedule_tab, null: false, foreign_key: true
      t.integer :position

      t.timestamps
    end
  end
end
