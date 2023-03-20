class AddPreviewableToReportSection < ActiveRecord::Migration[7.0]
  def change
    add_column :report_sections, :previewable, :boolean, default: false
  end
end
