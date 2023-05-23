class RemoveActiveFromEmployeeExtraEntitlement < ActiveRecord::Migration[7.0]
  def change
    remove_column :employee_extra_entitlements, :active, :boolean
  end
end
