json.extract! supplier, :id, :name, :contact_person, :phone, :address, :created_at, :updated_at
json.url supplier_url(supplier, format: :json)
