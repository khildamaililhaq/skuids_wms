module Invoices
  class CreateIncomeTransaction < ApplicationService
    option :invoice

    def call
      Transaction.create!(
        transaction_type: "INCOME",
        amount: invoice.amount,
        description: "Pembayaran Invoice #{invoice.invoice_number}",
        date: Date.current,
        reference_type: "Invoice",
        reference_id: invoice.id
      )

      Result.success
    rescue StandardError => e
      Result.failure(e.message)
    end
  end
end
