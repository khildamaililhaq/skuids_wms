class InquiryMaterial < ApplicationRecord
  belongs_to :project_inquiry, inverse_of: :inquiry_materials
  belongs_to :material

  validates :material, presence: true

  before_validation :set_current_price, on: :create

  private

  def set_current_price
    self.price ||= material&.price
  end
end
