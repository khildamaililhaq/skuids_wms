class ProjectInquiry < ApplicationRecord
  STATUSES = [ "Draft", "Sent", "Approved", "Rejected" ].freeze

  belongs_to :customer

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "customer_id", "grand_total", "id", "margin", "status", "tax", "title", "total_material_cost", "total_work_cost", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "customer" ]
  end

  has_many :inquiry_materials, dependent: :destroy, inverse_of: :project_inquiry
  has_many :inquiry_works, dependent: :destroy, inverse_of: :project_inquiry

  accepts_nested_attributes_for :inquiry_materials, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :inquiry_works, allow_destroy: true, reject_if: :all_blank

  before_validation :set_default_status, on: :create
  before_save :calculate_totals

  def calculate_totals
    self.total_material_cost = inquiry_materials.reject(&:marked_for_destruction?).sum do |item|
      item.total = (item.qty || 0) * (item.price || 0)
      item.total
    end

    self.total_work_cost = inquiry_works.reject(&:marked_for_destruction?).sum do |work|
      (work.qty || 0) * (work.price || 0)
    end

    subtotal = self.total_material_cost + self.total_work_cost
    margin_amount = subtotal * ((self.margin || 0) / 100.0)

    taxable_amount = subtotal + margin_amount
    tax_amount = taxable_amount * ((self.tax || 0) / 100.0)

    self.grand_total = taxable_amount + tax_amount
  end

  private

  def set_default_status
    self.status ||= "Draft"
  end
end
