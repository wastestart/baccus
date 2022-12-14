class CreateTimeLogs < ActiveRecord::Migration[7.0]
  def change
    create_table :time_logs do |t|
      t.date :date, null: false, index: true, unique: true
      t.string :notes

      t.timestamps
    end

  end
end
