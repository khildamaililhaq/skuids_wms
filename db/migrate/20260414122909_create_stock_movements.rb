class CreateStockMovements < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_movements do |t|
      t.references :material, null: false, foreign_key: true
      t.string :movement_type
      t.decimal :quantity
      t.string :reference_type
      t.integer :reference_id
      t.date :date

      t.timestamps
    end
  end
end
