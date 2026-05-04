module PurchaseOrders
  class ProcessCompletion < ApplicationService
    option :purchase_order

    def call
      ActiveRecord::Base.transaction do
        purchase_order.purchase_order_items.each do |item|
          StockMovement.create!(
            material: item.material,
            movement_type: "IN",
            quantity: item.qty,
            reference_type: "PurchaseOrder",
            reference_id: purchase_order.id,
            date: Date.current
          )
        end

        Transaction.create!(
          transaction_type: "EXPENSE",
          amount: purchase_order.total_amount,
          description: "Pembelian dari #{purchase_order.supplier.name} - PO ##{purchase_order.id}",
          date: Date.current,
          reference_type: "PurchaseOrder",
          reference_id: purchase_order.id
        )
      end

      Result.success
    rescue StandardError => e
      Result.failure(e.message)
    end
  end
end
