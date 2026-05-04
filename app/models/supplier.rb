class Supplier < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    [ "address", "contact_person", "created_at", "id", "name", "phone", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
