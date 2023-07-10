class Holiday < PlannedAbsence
  default_scope { joins(:duty_type).where("duty_types.holiday_entitlement = TRUE") }

  scope :active, -> { where(active: true) }
end
