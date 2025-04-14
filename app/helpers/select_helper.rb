module SelectHelper
  def adjustment_reasons_for_select(selected = nil)
    AdjustmentReason.includes(:adjustment_type).or(AdjustmentReason.where(id: selected)).where(active: true).order(:adjustment_type_id, :description).map { |adjustment_reason| ["#{adjustment_reason.adjustment_type.description} - #{adjustment_reason.description}", adjustment_reason.id] }
  end

  def adjustment_types_for_select
    AdjustmentType.all.order(:description).map { |adjustment_type| [adjustment_type.description, adjustment_type.id] }
  end

  def duty_types_for_select(selected = nil)
    DutyType.where(active: true).or(DutyType.where(id: selected)).order(:description).map { |duty_type| [duty_type.description, duty_type.id] }
  end

  def entitlement_periods_for_select
    EntitlementPeriod.order(start_date: :desc).map { |period| [period.description, period.id] }
  end

  def employees_for_select(selected = nil, restrict_to_route_types: false, route_type_id: nil)
    employee = Employee.where(active: true)
    employee = employee.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    employee = employee.where("restricted_route_types = '{}' OR ? = ANY(restricted_route_types)", route_type_id) if restrict_to_route_types && route_type_id.present?
    employee.or(Employee.where(id: selected)).order(:last_name).map { |employee| [employee.name, employee.id] }
  end

  def employee_roles_for_select(selected = nil)
    EmployeeRole.where(active: true).or(EmployeeRole.where(id: selected)).order(:description).map { |employee_role| [employee_role.description, employee_role.id] }
  end

  def extra_holiday_entitlement_reasons_for_select(selected = nil)
    ExtraHolidayEntitlementReason.where(active: true).or(ExtraHolidayEntitlementReason.where(id: selected)).order(:description).map { |extra_holiday_entitlement_reason| [extra_holiday_entitlement_reason.description, extra_holiday_entitlement_reason.id, "data-default": extra_holiday_entitlement_reason.default_days] }
  end

  def frequency_types_for_select
    FrequencyType.where(active: true).order(:weeks).map { |frequency_type| [frequency_type.description, frequency_type.id] }
  end

  def holiday_duty_types_for_select(selected = nil)
    DutyType.where(active: true, holiday_entitlement: true).or(DutyType.where(id: selected, holiday_entitlement: true)).order(:description).map { |duty_type| [duty_type.description, duty_type.id] }
  end

  def locations_for_select(selected = nil)
    location = Location.where(active: true)
    location = location.where(id: current_user.restricted_locations) if current_user.has_restricted_locations?
    location.or(Location.where(id: selected)).order(:name).map { |location| [location.name, location.id] }
  end

  def payroll_groups_for_select(selected = nil)
    PayrollGroup.where(active: true).or(PayrollGroup.where(id: selected)).order(:description).map { |payroll_group| [payroll_group.description, payroll_group.id] }
  end

  def plan_modification_reasons_for_select(selected = nil)
    PlanModificationReason.where(active: true).or(PlanModificationReason.where(id: selected)).order(:description).map { |plan_modification_reason| [plan_modification_reason.description, plan_modification_reason.id] }
  end

  def route_types_for_select(selected = nil)
    RouteType.where(active: true).or(RouteType.where(id: selected)).order(:description).map { |route_type| [route_type.description, route_type.id] }
  end

  def vehicles_for_select(selected = nil, restrict_to_route_types: false, route_type_id: nil)
    vehicle = Vehicle.where(active: true)
    vehicle = vehicle.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    vehicle = vehicle.where("restricted_route_types = '{}' OR ? = ANY(restricted_route_types)", route_type_id) if restrict_to_route_types && route_type_id.present?
    vehicle.or(Vehicle.where(id: selected)).order(:registration_no).map { |vehicle| [vehicle.registration_no, vehicle.id] }
  end

  def waste_types_for_select(selected = nil)
    WasteType.where(active: true).or(WasteType.where(id: selected)).order(:description).map { |waste_type| [waste_type.description, waste_type.id] }
  end
end
