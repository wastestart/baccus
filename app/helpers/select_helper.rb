module SelectHelper
  def locations_for_select(selected = nil)
    Location.where(active: true).or(Location.where(id: selected)).order(:name).map { |location| [location.name, location.id] }
  end

  def employee_roles_for_select(selected = nil)
    EmployeeRole.where(active: true).or(EmployeeRole.where(id: selected)).order(:description).map { |employee_role| [employee_role.description, employee_role.id] }
  end

  def adjustment_types_for_select(selected = nil)
    AdjustmentType.all.order(:description).map { |adjustment_type| [adjustment_type.description, adjustment_type.id] }
  end
end
