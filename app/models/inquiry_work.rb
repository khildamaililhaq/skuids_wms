class InquiryWork < ApplicationRecord
  belongs_to :project_inquiry, inverse_of: :inquiry_works
  belongs_to :work_type

  validates :work_type, presence: true

  before_validation :set_current_price, on: :create
  before_validation :set_default_estimate_hours, on: :create
  before_validation :set_default_qty, on: :create

  private

  def set_current_price
    self.price ||= work_type&.default_price
  end

  def set_default_estimate_hours
    self.estimate_hours ||= work_type&.estimate_hours
  end

  def set_default_qty
    self.qty ||= 1
  end
end
