json.extract! location, :id, :name, :address, :post_code, :active, :created_at, :updated_at
json.url location_url(location, format: :json)
