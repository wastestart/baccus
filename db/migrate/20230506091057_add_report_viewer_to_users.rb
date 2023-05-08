class AddReportViewerToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :report_viewer, :boolean, default: false
  end
end
