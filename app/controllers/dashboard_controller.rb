class DashboardController < ApplicationController
  def index
    @total_materials = Material.count
    @total_stock_value = Material.sum("current_stock * price")
    @active_inquiries = ProjectInquiry.where(status: [ "Draft", "Sent" ]).count
    @pending_invoices = Invoice.where(status: "unpaid").count
    @total_pending_amount = Invoice.where(status: "unpaid").sum(:amount)

    @recent_transactions = Transaction.order(date: :desc, created_at: :desc).limit(5)

    # Financial summary for chart (mocking last 6 months or just summary)
    @income_total = Transaction.where(transaction_type: "INCOME").sum(:amount)
    @expense_total = Transaction.where(transaction_type: "EXPENSE").sum(:amount)
    @balance = @income_total - @expense_total
  end
end
