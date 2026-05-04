json.extract! project_execution, :id, :project_inquiry_id, :status, :start_date, :end_date, :progress, :created_at, :updated_at
json.url project_execution_url(project_execution, format: :json)
