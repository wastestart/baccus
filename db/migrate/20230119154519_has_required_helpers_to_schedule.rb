class HasRequiredHelpersToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :has_helper_numbers, :boolean, default: false

    Schedule.all.each do |schedule|
      schedule.has_helper_numbers = schedule.count_of_helpers >= schedule.helper_number
      schedule.save
    end
  end
end
