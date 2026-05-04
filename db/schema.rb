# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_15_120001) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "customers", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "phone"
    t.datetime "updated_at", null: false
  end

  create_table "inquiry_materials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "material_id", null: false
    t.decimal "price"
    t.bigint "project_inquiry_id", null: false
    t.decimal "qty"
    t.decimal "total"
    t.datetime "updated_at", null: false
    t.index ["material_id"], name: "index_inquiry_materials_on_material_id"
    t.index ["project_inquiry_id"], name: "index_inquiry_materials_on_project_inquiry_id"
  end

  create_table "inquiry_works", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "estimate_hours", precision: 10, scale: 2
    t.decimal "price"
    t.bigint "project_inquiry_id", null: false
    t.decimal "qty"
    t.datetime "updated_at", null: false
    t.bigint "work_type_id", null: false
    t.index ["project_inquiry_id"], name: "index_inquiry_works_on_project_inquiry_id"
    t.index ["work_type_id"], name: "index_inquiry_works_on_work_type_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.date "due_date"
    t.string "invoice_number"
    t.bigint "project_execution_id", null: false
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["project_execution_id"], name: "index_invoices_on_project_execution_id"
  end

  create_table "materials", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "current_stock"
    t.text "description"
    t.string "name"
    t.decimal "price"
    t.string "sku"
    t.string "unit"
    t.datetime "updated_at", null: false
  end

  create_table "project_execution_works", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.decimal "estimate_hours", precision: 10, scale: 2
    t.bigint "project_execution_id", null: false
    t.string "status", default: "todo", null: false
    t.datetime "updated_at", null: false
    t.bigint "work_type_id", null: false
    t.index ["project_execution_id"], name: "index_project_execution_works_on_project_execution_id"
    t.index ["work_type_id"], name: "index_project_execution_works_on_work_type_id"
  end

  create_table "project_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "end_date"
    t.integer "progress"
    t.bigint "project_inquiry_id", null: false
    t.date "start_date"
    t.string "status"
    t.datetime "updated_at", null: false
    t.index ["project_inquiry_id"], name: "index_project_executions_on_project_inquiry_id"
  end

  create_table "project_inquiries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "customer_id", null: false
    t.decimal "grand_total"
    t.decimal "margin"
    t.string "status"
    t.decimal "tax"
    t.string "title"
    t.decimal "total_material_cost"
    t.decimal "total_work_cost"
    t.datetime "updated_at", null: false
    t.string "vin"
    t.index ["customer_id"], name: "index_project_inquiries_on_customer_id"
  end

  create_table "purchase_order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "material_id", null: false
    t.decimal "price"
    t.bigint "purchase_order_id", null: false
    t.decimal "qty"
    t.datetime "updated_at", null: false
    t.index ["material_id"], name: "index_purchase_order_items_on_material_id"
    t.index ["purchase_order_id"], name: "index_purchase_order_items_on_purchase_order_id"
  end

  create_table "purchase_orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "status"
    t.bigint "supplier_id", null: false
    t.decimal "total_amount"
    t.datetime "updated_at", null: false
    t.index ["supplier_id"], name: "index_purchase_orders_on_supplier_id"
  end

  create_table "stock_movements", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.bigint "material_id", null: false
    t.string "movement_type"
    t.decimal "quantity"
    t.integer "reference_id"
    t.string "reference_type"
    t.datetime "updated_at", null: false
    t.index ["material_id"], name: "index_stock_movements_on_material_id"
  end

  create_table "suppliers", force: :cascade do |t|
    t.text "address"
    t.string "contact_person"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "phone"
    t.datetime "updated_at", null: false
  end

  create_table "transactions", force: :cascade do |t|
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.date "date"
    t.text "description"
    t.integer "reference_id"
    t.string "reference_type"
    t.string "transaction_type"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.string "role", default: "staff", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "work_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "default_price"
    t.text "description"
    t.decimal "estimate_hours", precision: 10, scale: 2, default: "0.0", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "inquiry_materials", "materials"
  add_foreign_key "inquiry_materials", "project_inquiries"
  add_foreign_key "inquiry_works", "project_inquiries"
  add_foreign_key "inquiry_works", "work_types"
  add_foreign_key "invoices", "project_executions"
  add_foreign_key "project_execution_works", "project_executions"
  add_foreign_key "project_execution_works", "work_types"
  add_foreign_key "project_executions", "project_inquiries"
  add_foreign_key "project_inquiries", "customers"
  add_foreign_key "purchase_order_items", "materials"
  add_foreign_key "purchase_order_items", "purchase_orders"
  add_foreign_key "purchase_orders", "suppliers"
  add_foreign_key "stock_movements", "materials"
end
