class CreateProjectInquiries < ActiveRecord::Migration[8.1]
  def change
    create_table :project_inquiries do |t|
      t.references :customer, null: false, foreign_key: true
      t.string :title
      t.string :status
      t.decimal :total_material_cost
      t.decimal :total_work_cost
      t.decimal :margin
      t.decimal :tax
      t.decimal :grand_total

      t.timestamps
    end
  end
end
