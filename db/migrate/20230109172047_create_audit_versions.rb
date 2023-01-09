class CreateAuditVersions < ActiveRecord::Migration[7.0]
  def change
    create_view :audit_versions
  end
end
