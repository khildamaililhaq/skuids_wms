class CreateMaterials < ActiveRecord::Migration[8.1]
  def change
    create_table :materials do |t|
      t.string :name
      t.string :sku
      t.string :unit
      t.decimal :price
      t.text :description
      t.decimal :current_stock

      t.timestamps
    end
  end
end
