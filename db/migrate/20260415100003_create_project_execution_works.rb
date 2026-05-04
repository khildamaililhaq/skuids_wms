class CreateProjectExecutionWorks < ActiveRecord::Migration[8.1]
  def change
    create_table :project_execution_works do |t|
      t.references :project_execution, null: false, foreign_key: true
      t.references :work_type, null: false, foreign_key: true
      t.decimal :estimate_hours, precision: 10, scale: 2
      t.string :status, null: false, default: "todo"
      t.datetime :completed_at

      t.timestamps
    end
  end
end
