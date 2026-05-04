class Material < ApplicationRecord
  has_many :stock_movements, dependent: :restrict_with_error

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "current_stock", "description", "id", "name", "price", "sku", "unit", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "stock_movements" ]
  end

  def recalculate_stock!
    result = Inventory::RecalculateStock.call(material: self)
    raise StandardError, result.error if result.failure?

    result.value
  end
end
