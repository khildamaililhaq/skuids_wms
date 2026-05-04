class CreateWorkTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :work_types do |t|
      t.string :name
      t.text :description
      t.decimal :default_price

      t.timestamps
    end
  end
end
