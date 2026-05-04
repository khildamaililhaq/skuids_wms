json.extract! invoice, :id, :project_execution_id, :invoice_number, :amount, :status, :due_date, :created_at, :updated_at
json.url invoice_url(invoice, format: :json)
