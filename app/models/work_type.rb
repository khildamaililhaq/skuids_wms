class WorkType < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "default_price", "description", "estimate_hours", "id", "name", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
