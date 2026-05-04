class AddEstimateHoursToWorkTypes < ActiveRecord::Migration[8.1]
  def change
    add_column :work_types, :estimate_hours, :decimal, precision: 10, scale: 2, default: 0, null: false
  end
end
