json.extract! duty_type, :id, :description, :working, :authorised, :active, :payroll_groups, :default_adjustment_reason_id, :created_at, :updated_at
json.default_adjustment_reason duty_type.default_adjustment_reason, :id, :description, :amount, :adjustment_type_id, :active, :created_at, :updated_at if duty_type.default_adjustment_reason.present?
json.url duty_type_url(duty_type, format: :json)
