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

ActiveRecord::Schema[8.1].define(version: 2026_10_28_105456) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "listings", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "title", null: false
    t.text "description", null: false
    t.string "category", null: false
    t.datetime "starts_at", null: false
    t.datetime "ends_at", null: false
    t.string "location"
    t.integer "capacity", default: 5, null: false
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_listings_on_user_id"
    t.check_constraint "capacity >= 1 AND capacity <= 30", name: "listings_capacity_range"
    t.check_constraint "char_length(description) <= 250", name: "listings_description_length"
    t.check_constraint "char_length(location::text) <= 100", name: "listings_location_length"
    t.check_constraint "char_length(title::text) <= 50", name: "listings_title_length"
    t.check_constraint "ends_at > starts_at", name: "listings_ends_after_starts"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest", null: false
    t.string "department", null: false
    t.text "about"
    t.boolean "activated", default: false, null: false
    t.float "average_rating", default: 0.0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.check_constraint "average_rating >= 0::double precision AND average_rating <= 5::double precision", name: "users_average_rating_range"
    t.check_constraint "char_length(about) <= 500", name: "users_about_length"
  end

  add_foreign_key "listings", "users", on_delete: :cascade
end
