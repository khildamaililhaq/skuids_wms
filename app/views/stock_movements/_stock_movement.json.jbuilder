json.extract! stock_movement, :id, :material_id, :movement_type, :quantity, :reference_type, :reference_id, :date, :created_at, :updated_at
json.url stock_movement_url(stock_movement, format: :json)
