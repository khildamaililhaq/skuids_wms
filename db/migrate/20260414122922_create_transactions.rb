class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.string :transaction_type
      t.decimal :amount
      t.text :description
      t.date :date
      t.string :reference_type
      t.integer :reference_id

      t.timestamps
    end
  end
end
