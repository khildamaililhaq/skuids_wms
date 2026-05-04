class AddQtyToInquiryWorks < ActiveRecord::Migration[8.1]
  def change
    return if column_exists?(:inquiry_works, :qty)

    add_column :inquiry_works, :qty, :decimal
  end
end
