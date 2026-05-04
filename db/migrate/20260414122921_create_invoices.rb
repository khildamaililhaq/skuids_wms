class CreateInvoices < ActiveRecord::Migration[8.1]
  def change
    create_table :invoices do |t|
      t.references :project_execution, null: false, foreign_key: true
      t.string :invoice_number
      t.decimal :amount
      t.string :status
      t.date :due_date

      t.timestamps
    end
  end
end
