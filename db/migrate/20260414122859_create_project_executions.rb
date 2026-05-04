class CreateProjectExecutions < ActiveRecord::Migration[8.1]
  def change
    create_table :project_executions do |t|
      t.references :project_inquiry, null: false, foreign_key: true
      t.string :status
      t.date :start_date
      t.date :end_date
      t.integer :progress

      t.timestamps
    end
  end
end
