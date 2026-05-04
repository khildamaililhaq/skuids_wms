class StockMovement < ApplicationRecord
  belongs_to :material

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "date", "id", "material_id", "movement_type", "quantity", "reference_id", "reference_type", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "material" ]
  end

  validates :movement_type, presence: true, inclusion: { in: %w[IN OUT OPNAME] }
  validates :quantity, presence: true, numericality: true

  after_save :update_material_stock
  after_destroy :update_material_stock

  private

  def update_material_stock
    result = Inventory::RecalculateStock.call(material: material)
    raise StandardError, result.error if result.failure?
  end
end
