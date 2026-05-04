class Invoice < ApplicationRecord
  belongs_to :project_execution

  def self.ransackable_attributes(auth_object = nil)
    [ "amount", "created_at", "due_date", "id", "invoice_number", "project_execution_id", "status", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "project_execution" ]
  end

  STATUSES = %w[unpaid paid].freeze
  validates :status, inclusion: { in: STATUSES }

  after_update :create_income_transaction, if: -> { saved_change_to_status? && status == "paid" }

  private

  def create_income_transaction
    result = Invoices::CreateIncomeTransaction.call(invoice: self)
    raise StandardError, result.error if result.failure?
  end
end
