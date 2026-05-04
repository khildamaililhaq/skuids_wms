class AddEstimateHoursToInquiryWorks < ActiveRecord::Migration[8.1]
  def change
    add_column :inquiry_works, :estimate_hours, :decimal, precision: 10, scale: 2
  end
end
