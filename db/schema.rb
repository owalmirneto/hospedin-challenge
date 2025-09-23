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

ActiveRecord::Schema[8.0].define(version: 2025_09_23_154408) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "customers", force: :cascade do |t|
    t.string "name", null: false
    t.string "email_address", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_customers_on_email_address", unique: true
  end

  create_table "invoice_items", force: :cascade do |t|
    t.bigint "invoice_id", null: false
    t.string "itemable_type", null: false
    t.bigint "itemable_id", null: false
    t.integer "price_cents", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invoice_id"], name: "index_invoice_items_on_invoice_id"
    t.index ["itemable_type", "itemable_id"], name: "index_invoice_items_on_itemable"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "customer_id", null: false
    t.integer "status"
    t.date "due_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_invoices_on_customer_id"
  end

  create_table "payments", force: :cascade do |t|
    t.bigint "invoice_id", null: false
    t.integer "status", default: 0, null: false
    t.integer "gateway", default: 0, null: false
    t.integer "total_amount_cents"
    t.string "gateway_payment_id"
    t.jsonb "gateway_payload", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["invoice_id"], name: "index_payments_on_invoice_id"
  end

  create_table "plan_products", force: :cascade do |t|
    t.bigint "plan_id", null: false
    t.bigint "product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["plan_id", "product_id"], name: "index_plan_products_on_plan_id_and_product_id", unique: true
    t.index ["plan_id"], name: "index_plan_products_on_plan_id"
    t.index ["product_id"], name: "index_plan_products_on_product_id"
  end

  create_table "plans", force: :cascade do |t|
    t.string "name", null: false
    t.integer "rooms"
    t.integer "price_cents", null: false
    t.integer "trial_period_days", default: 7, null: false
    t.boolean "extra", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "products", force: :cascade do |t|
    t.integer "kind"
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "subscriptions", force: :cascade do |t|
    t.bigint "customer_id", null: false
    t.bigint "payment_id", null: false
    t.datetime "trial_start_at", null: false
    t.datetime "start_at", null: false
    t.datetime "expires_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "payment_id"], name: "index_subscriptions_on_customer_id_and_payment_id", unique: true
    t.index ["customer_id"], name: "index_subscriptions_on_customer_id"
    t.index ["payment_id"], name: "index_subscriptions_on_payment_id"
  end

  add_foreign_key "invoice_items", "invoices"
  add_foreign_key "invoices", "customers"
  add_foreign_key "payments", "invoices"
  add_foreign_key "plan_products", "plans"
  add_foreign_key "plan_products", "products"
  add_foreign_key "subscriptions", "customers"
  add_foreign_key "subscriptions", "payments"
end
