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

ActiveRecord::Schema[8.0].define(version: 2026_02_17_221354) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "launches", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "lti_registration_id", null: false
    t.string "user_id", null: false
    t.string "context_id"
    t.string "resource_link_id"
    t.text "roles", default: [], array: true
    t.string "name"
    t.string "email"
    t.string "given_name"
    t.string "family_name"
    t.jsonb "launch_data", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lti_registration_id", "user_id", "context_id"], name: "idx_launches_on_reg_user_context"
    t.index ["lti_registration_id"], name: "index_launches_on_lti_registration_id"
  end

  create_table "lti_deployments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "lti_platform_id", null: false
    t.string "deployment_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["lti_platform_id", "deployment_id"], name: "idx_deployments_on_platform_and_id", unique: true
    t.index ["lti_platform_id"], name: "index_lti_deployments_on_lti_platform_id"
  end

  create_table "lti_platforms", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "issuer", null: false
    t.string "name", null: false
    t.string "auth_endpoint", null: false
    t.string "token_endpoint", null: false
    t.string "jwks_uri", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["issuer"], name: "index_lti_platforms_on_issuer", unique: true
  end

  create_table "lti_registrations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "lti_deployment_id", null: false
    t.string "client_id", null: false
    t.text "public_key", null: false
    t.text "private_key", null: false
    t.string "tool_name", null: false
    t.jsonb "configuration", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_lti_registrations_on_client_id", unique: true
    t.index ["lti_deployment_id"], name: "index_lti_registrations_on_lti_deployment_id"
  end

  create_table "polls", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "lti_registration_id", null: false
    t.string "context_id", null: false
    t.string "creator_id", null: false
    t.text "question", null: false
    t.jsonb "options", default: [], null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["context_id", "created_at"], name: "index_polls_on_context_id_and_created_at"
    t.index ["lti_registration_id"], name: "index_polls_on_lti_registration_id"
  end

  create_table "votes", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "poll_id", null: false
    t.string "user_id", null: false
    t.integer "option_index", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["poll_id", "user_id"], name: "index_votes_on_poll_id_and_user_id", unique: true
    t.index ["poll_id"], name: "index_votes_on_poll_id"
  end

  add_foreign_key "launches", "lti_registrations"
  add_foreign_key "lti_deployments", "lti_platforms"
  add_foreign_key "lti_registrations", "lti_deployments"
  add_foreign_key "polls", "lti_registrations"
  add_foreign_key "votes", "polls"
end
