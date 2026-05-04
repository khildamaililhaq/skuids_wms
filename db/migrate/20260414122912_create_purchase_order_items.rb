class CreatePurchaseOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :purchase_order_items do |t|
      t.references :purchase_order, null: false, foreign_key: true
      t.references :material, null: false, foreign_key: true
      t.decimal :qty
      t.decimal :price

      t.timestamps
    end
  end
end
