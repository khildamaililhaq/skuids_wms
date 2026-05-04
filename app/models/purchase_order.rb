class PurchaseOrder < ApplicationRecord
  belongs_to :supplier

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "id", "status", "supplier_id", "total_amount", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "supplier" ]
  end

  has_many :purchase_order_items, dependent: :destroy
  accepts_nested_attributes_for :purchase_order_items, allow_destroy: true

  STATUSES = %w[draft completed].freeze
  validates :status, inclusion: { in: STATUSES }

  after_update :process_completed_order, if: -> { saved_change_to_status? && status == "completed" }

  private

  def process_completed_order
    result = PurchaseOrders::ProcessCompletion.call(purchase_order: self)
    raise StandardError, result.error if result.failure?
  end
end
