class AddVinToProjectInquiries < ActiveRecord::Migration[8.1]
  def change
    add_column :project_inquiries, :vin, :string
  end
end
