json.extract! adjustment_reason, :id, :description, :amount, :adjustment_type_id, :created_at, :updated_at
json.url adjustment_reason_url(adjustment_reason, format: :json)
