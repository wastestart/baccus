class AddHandledByToHolidayRequest < ActiveRecord::Migration[7.0]
  def change
    add_reference :holiday_requests, :handled_by, foreign_key: { to_table: :users }, null: true
  end
end
