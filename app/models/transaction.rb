class Transaction < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    [ "amount", "created_at", "date", "description", "id", "reference_id", "reference_type", "transaction_type", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
