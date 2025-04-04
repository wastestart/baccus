class AddRequireRouteTypeScheduleCreateToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :require_route_type_schedule_create, :boolean, default: true
  end
end
