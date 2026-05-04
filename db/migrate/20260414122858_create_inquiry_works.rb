class CreateInquiryWorks < ActiveRecord::Migration[8.1]
  def change
    create_table :inquiry_works do |t|
      t.references :project_inquiry, null: false, foreign_key: true
      t.references :work_type, null: false, foreign_key: true
      t.decimal :price

      t.timestamps
    end
  end
end
