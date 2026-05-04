json.extract! project_inquiry, :id, :customer_id, :title, :status, :total_material_cost, :total_work_cost, :margin, :tax, :grand_total, :created_at, :updated_at
json.url project_inquiry_url(project_inquiry, format: :json)
