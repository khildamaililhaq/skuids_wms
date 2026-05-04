module Inventory
  class RecalculateStock < ApplicationService
    option :material

    def call
      latest_opname = material.stock_movements.where(movement_type: "OPNAME").order(date: :desc, created_at: :desc).first

      base_stock = latest_opname ? latest_opname.quantity : 0
      subsequent_movements = if latest_opname
        material.stock_movements.where(
          "date > ? OR (date = ? AND created_at > ?)",
          latest_opname.date,
          latest_opname.date,
          latest_opname.created_at
        )
      else
        material.stock_movements.where.not(movement_type: "OPNAME")
      end

      total_in = subsequent_movements.where(movement_type: "IN").sum(:quantity)
      total_out = subsequent_movements.where(movement_type: "OUT").sum(:quantity)

      new_stock = base_stock + total_in - total_out
      material.update_column(:current_stock, new_stock)

      Result.success(new_stock)
    rescue StandardError => e
      Result.failure(e.message)
    end
  end
end
