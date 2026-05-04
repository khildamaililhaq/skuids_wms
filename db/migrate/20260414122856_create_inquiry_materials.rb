class CreateInquiryMaterials < ActiveRecord::Migration[8.1]
  def change
    create_table :inquiry_materials do |t|
      t.references :project_inquiry, null: false, foreign_key: true
      t.references :material, null: false, foreign_key: true
      t.decimal :qty
      t.decimal :price
      t.decimal :total

      t.timestamps
    end
  end
end
