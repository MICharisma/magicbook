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

ActiveRecord::Schema[8.1].define(version: 2026_12_14_140000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.uuid "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "ahoy_events", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "name", null: false
    t.jsonb "properties", default: {}, null: false
    t.datetime "time", null: false
    t.uuid "user_id"
    t.uuid "visit_id", null: false
    t.index ["name", "time"], name: "index_ahoy_events_on_name_and_time"
    t.index ["properties"], name: "index_ahoy_events_on_properties", opclass: :jsonb_path_ops, using: :gin
    t.index ["user_id"], name: "index_ahoy_events_on_user_id"
    t.index ["visit_id"], name: "index_ahoy_events_on_visit_id"
  end

  create_table "ahoy_visits", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "app_version"
    t.string "browser"
    t.string "city"
    t.string "country"
    t.string "device_type"
    t.string "ip"
    t.text "landing_page"
    t.float "latitude"
    t.float "longitude"
    t.string "os"
    t.string "os_version"
    t.string "platform"
    t.text "referrer"
    t.string "referring_domain"
    t.string "region"
    t.datetime "started_at"
    t.text "user_agent"
    t.uuid "user_id"
    t.string "utm_campaign"
    t.string "utm_content"
    t.string "utm_medium"
    t.string "utm_source"
    t.string "utm_term"
    t.string "visit_token"
    t.string "visitor_token"
    t.index ["user_id"], name: "index_ahoy_visits_on_user_id"
    t.index ["visit_token"], name: "index_ahoy_visits_on_visit_token", unique: true
    t.index ["visitor_token", "started_at"], name: "index_ahoy_visits_on_visitor_token_and_started_at"
  end

  create_table "books", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", precision: nil, null: false
    t.string "pdf"
    t.integer "price_cents", default: 500, null: false
    t.string "title"
    t.datetime "updated_at", precision: nil, null: false
    t.string "version"
  end

  create_table "card_concepts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "keywords", default: [], null: false, array: true
    t.string "name", null: false
    t.string "oracle_id"
    t.text "oracle_text", default: "", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_card_concepts_on_name", unique: true
    t.index ["oracle_id"], name: "index_card_concepts_on_oracle_id", unique: true, where: "(oracle_id IS NOT NULL)"
  end

  create_table "card_function_assignments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "card_concept_id", null: false
    t.uuid "card_function_id", null: false
    t.datetime "created_at", null: false
    t.string "source", default: "manual", null: false
    t.datetime "updated_at", null: false
    t.index ["card_concept_id", "card_function_id"], name: "index_card_function_assignments_on_concept_and_function", unique: true
    t.index ["card_concept_id"], name: "index_card_function_assignments_on_card_concept_id"
    t.index ["card_function_id"], name: "index_card_function_assignments_on_card_function_id"
    t.index ["source"], name: "index_card_function_assignments_on_source"
  end

  create_table "card_function_relations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "child_function_id", null: false
    t.datetime "created_at", null: false
    t.uuid "parent_function_id", null: false
    t.datetime "updated_at", null: false
    t.index ["child_function_id"], name: "index_card_function_relations_on_child_function_id"
    t.index ["parent_function_id", "child_function_id"], name: "index_card_function_relations_on_parent_and_child", unique: true
    t.index ["parent_function_id"], name: "index_card_function_relations_on_parent_function_id"
  end

  create_table "card_functions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_card_functions_on_name", unique: true
    t.index ["slug"], name: "index_card_functions_on_slug", unique: true
  end

  create_table "card_inclusions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "card_id"
    t.datetime "created_at", precision: nil, null: false
    t.uuid "piece_id"
    t.string "piece_type"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["card_id"], name: "index_card_inclusions_on_card_id"
  end

  create_table "card_sets", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.integer "category", default: 6, null: false
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.date "released_on"
    t.string "set_type"
    t.datetime "updated_at", null: false
    t.index ["category"], name: "index_card_sets_on_category"
    t.index ["code"], name: "index_card_sets_on_code", unique: true
  end

  create_table "cards", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "card_concept_id", null: false
    t.uuid "card_set_id"
    t.string "collector_number"
    t.integer "colors"
    t.integer "converted_mana_cost"
    t.datetime "created_at", precision: nil, null: false
    t.string "image_url"
    t.integer "multiverse_id"
    t.string "name"
    t.boolean "preferred", default: false, null: false
    t.date "released_on"
    t.string "scryfall_id"
    t.integer "types"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["card_concept_id", "card_set_id"], name: "index_cards_on_concept_and_set", unique: true, where: "(card_set_id IS NOT NULL)"
    t.index ["card_concept_id"], name: "index_cards_on_card_concept_id"
    t.index ["card_concept_id"], name: "index_cards_on_preferred_concept", unique: true, where: "preferred"
    t.index ["card_set_id"], name: "index_cards_on_card_set_id"
    t.index ["scryfall_id"], name: "index_cards_on_scryfall_id", unique: true, where: "(scryfall_id IS NOT NULL)"
  end

  create_table "chapters", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.text "subtitle"
    t.string "title"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "citations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.text "finding"
    t.text "source"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "editions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "book_id"
    t.datetime "created_at", precision: nil, null: false
    t.integer "major"
    t.integer "minor"
    t.text "note"
    t.integer "patch"
    t.string "pdf"
    t.datetime "release", precision: nil
    t.datetime "updated_at", precision: nil, null: false
    t.index ["book_id"], name: "index_editions_on_book_id"
  end

  create_table "format_sets", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "card_set_id", null: false
    t.datetime "created_at", null: false
    t.uuid "format_id", null: false
    t.date "legal_from"
    t.date "legal_until"
    t.datetime "updated_at", null: false
    t.index ["card_set_id"], name: "index_format_sets_on_card_set_id"
    t.index ["format_id", "card_set_id"], name: "index_format_sets_on_format_id_and_card_set_id", unique: true
    t.index ["format_id"], name: "index_format_sets_on_format_id"
  end

  create_table "formats", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_formats_on_code", unique: true
    t.index ["name"], name: "index_formats_on_name", unique: true
  end

  create_table "identifiers", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "email"
    t.uuid "mage_id"
    t.uuid "magician_id"
    t.uuid "muggle_id"
    t.string "provider"
    t.string "uid"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["mage_id"], name: "index_identifiers_on_mage_id"
    t.index ["magician_id"], name: "index_identifiers_on_magician_id"
    t.index ["muggle_id"], name: "index_identifiers_on_muggle_id"
    t.index ["provider", "uid"], name: "index_identifiers_on_provider_and_uid", unique: true
  end

  create_table "invitations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "inviter_id", null: false
    t.uuid "mage_id", null: false
    t.uuid "purchase_id", null: false
    t.datetime "updated_at", null: false
    t.index ["inviter_id"], name: "index_invitations_on_inviter_id"
    t.index ["mage_id"], name: "index_invitations_on_mage_id"
    t.index ["purchase_id", "mage_id"], name: "index_invitations_on_purchase_id_and_mage_id", unique: true
    t.index ["purchase_id"], name: "index_invitations_on_purchase_id"
  end

  create_table "listed_items", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "content_id"
    t.string "content_type"
    t.datetime "created_at", precision: nil, null: false
    t.text "designation"
    t.text "expression"
    t.uuid "list_id"
    t.integer "moderation_revision", default: 1, null: false
    t.integer "ordering"
    t.integer "privacy"
    t.uuid "replacing"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["list_id"], name: "index_listed_items_on_list_id"
  end

  create_table "lists", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.text "description"
    t.uuid "mage_id"
    t.uuid "magician_id"
    t.integer "mode"
    t.integer "moderation_revision", default: 1, null: false
    t.string "name"
    t.integer "pin"
    t.integer "privacy"
    t.integer "suggestability"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["mage_id"], name: "index_lists_on_mage_id"
    t.index ["magician_id"], name: "index_lists_on_magician_id"
  end

  create_table "mages", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "authentication_token"
    t.datetime "authentication_token_created_at"
    t.datetime "confirmation_sent_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.inet "current_sign_in_ip"
    t.string "display_name"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at"
    t.inet "last_sign_in_ip"
    t.datetime "magic_link_sent_at"
    t.string "magic_link_token_digest"
    t.boolean "must_set_password", default: false, null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", null: false
    t.string "username"
    t.string "webauthn_user_handle"
    t.index "lower((username)::text)", name: "index_mages_on_lower_username", unique: true, where: "(username IS NOT NULL)"
    t.index ["authentication_token"], name: "index_mages_on_authentication_token", unique: true
    t.index ["confirmation_token"], name: "index_mages_on_confirmation_token", unique: true
    t.index ["email"], name: "index_mages_on_email", unique: true
    t.index ["magic_link_token_digest"], name: "index_mages_on_magic_link_token_digest", unique: true
    t.index ["reset_password_token"], name: "index_mages_on_reset_password_token", unique: true
    t.index ["webauthn_user_handle"], name: "index_mages_on_webauthn_user_handle", unique: true
  end

  create_table "magicians", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "authentication_token"
    t.datetime "authentication_token_created_at", precision: nil
    t.datetime "confirmation_sent_at", precision: nil
    t.string "confirmation_token"
    t.datetime "confirmed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "current_sign_in_at", precision: nil
    t.inet "current_sign_in_ip"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "last_sign_in_at", precision: nil
    t.inet "last_sign_in_ip"
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["confirmation_token"], name: "index_magicians_on_confirmation_token", unique: true
    t.index ["email"], name: "index_magicians_on_email", unique: true
    t.index ["reset_password_token"], name: "index_magicians_on_reset_password_token", unique: true
  end

  create_table "moderation_annotations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "attribution", null: false
    t.datetime "created_at", null: false
    t.string "epistemic_grade"
    t.string "kind", null: false
    t.string "nuance_codes", default: [], null: false, array: true
    t.string "promotion_gate", default: "eligible_with_annotation", null: false
    t.uuid "source_decision_id", null: false
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.text "summary", null: false
    t.datetime "superseded_at"
    t.datetime "updated_at", null: false
    t.index ["subject_type", "subject_id"], name: "idx_moderation_annotations_active_subject", where: "(superseded_at IS NULL)"
  end

  create_table "moderation_appeals", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "appellant_id", null: false
    t.text "appellant_note"
    t.string "appellant_type", null: false
    t.datetime "created_at", null: false
    t.uuid "resolution_decision_id"
    t.datetime "resolved_at"
    t.string "status", default: "open", null: false
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.uuid "target_decision_id", null: false
    t.datetime "updated_at", null: false
    t.index ["subject_type", "subject_id"], name: "one_open_appeal_per_subject", unique: true, where: "((status)::text = 'open'::text)"
  end

  create_table "moderation_authorizations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "actor_id", null: false
    t.string "actor_kind", default: "human", null: false
    t.string "actor_type", null: false
    t.string "capabilities", default: [], null: false, array: true
    t.datetime "created_at", null: false
    t.datetime "decided_at"
    t.uuid "decided_by_id"
    t.string "decided_by_type"
    t.text "decision_reason"
    t.datetime "expires_at"
    t.integer "lock_version", default: 0, null: false
    t.datetime "nominated_at"
    t.uuid "nominated_by_id"
    t.string "nominated_by_type"
    t.text "nomination_reason"
    t.text "revocation_reason"
    t.datetime "revoked_at"
    t.uuid "revoked_by_id"
    t.string "revoked_by_type"
    t.jsonb "scope", default: {}, null: false
    t.datetime "starts_at"
    t.string "status", default: "pending", null: false
    t.datetime "updated_at", null: false
    t.index ["actor_type", "actor_id", "status"], name: "idx_moderation_authorizations_actor_status"
    t.index ["actor_type", "actor_id"], name: "idx_moderation_authorizations_one_active_per_actor", unique: true, where: "((status)::text = 'active'::text)"
    t.index ["actor_type", "actor_id"], name: "idx_moderation_authorizations_one_pending_per_actor", unique: true, where: "((status)::text = 'pending'::text)"
    t.index ["status", "created_at"], name: "idx_moderation_authorizations_status_created"
  end

  create_table "moderation_decisions", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "action", null: false
    t.uuid "actor_id"
    t.string "actor_kind", null: false
    t.jsonb "actor_metadata", default: {}, null: false
    t.string "actor_type"
    t.text "author_feedback"
    t.datetime "created_at", null: false
    t.string "decision_mode", default: "human", null: false
    t.string "disposition", null: false
    t.string "from_status"
    t.text "internal_reason"
    t.string "nuance_codes", default: [], null: false, array: true
    t.string "policy_version"
    t.jsonb "public_context"
    t.string "request_key"
    t.integer "revision", null: false
    t.jsonb "roll_metadata", default: {}, null: false
    t.string "severity", default: "none", null: false
    t.jsonb "snapshot", default: {}, null: false
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.uuid "supersedes_decision_id"
    t.string "to_status", null: false
    t.index ["actor_type", "actor_id", "created_at"], name: "idx_moderation_decisions_actor"
    t.index ["actor_type", "actor_id", "request_key"], name: "idx_moderation_decisions_request_key", unique: true, where: "(request_key IS NOT NULL)"
    t.index ["subject_type", "subject_id", "created_at"], name: "idx_moderation_decisions_subject"
  end

  create_table "moderation_escalations", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "captured_status", null: false
    t.datetime "created_at", null: false
    t.integer "lock_version", default: 0, null: false
    t.text "reason", null: false
    t.string "request_key", null: false
    t.uuid "requested_by_id", null: false
    t.string "requested_by_type", null: false
    t.string "resolution"
    t.uuid "resolution_decision_id"
    t.text "resolution_reason"
    t.datetime "resolved_at"
    t.uuid "resolved_by_id"
    t.string "resolved_by_type"
    t.integer "revision", null: false
    t.jsonb "snapshot", default: {}, null: false
    t.uuid "subject_id", null: false
    t.string "subject_label"
    t.uuid "subject_owner_id"
    t.string "subject_owner_type"
    t.string "subject_type", null: false
    t.datetime "updated_at", null: false
    t.index ["requested_by_type", "requested_by_id", "request_key"], name: "idx_moderation_escalations_request_key", unique: true
    t.index ["subject_type", "subject_id"], name: "one_open_escalation_per_subject", unique: true, where: "(resolved_at IS NULL)"
  end

  create_table "moderation_reports", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "note"
    t.string "reason", null: false
    t.uuid "reporter_id"
    t.string "reporter_type"
    t.string "resolution"
    t.uuid "resolution_decision_id"
    t.datetime "resolved_at"
    t.uuid "resolved_by_id"
    t.string "resolved_by_type"
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.datetime "updated_at", null: false
    t.index ["resolved_at", "subject_type", "subject_id"], name: "idx_moderation_reports_resolved_subject"
    t.index ["subject_type", "subject_id", "reporter_type", "reporter_id"], name: "idx_moderation_reports_open_reporter", unique: true, where: "(resolved_at IS NULL)"
  end

  create_table "moderation_role_assignments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "actor_id", null: false
    t.string "actor_type", null: false
    t.uuid "assigned_by_id"
    t.string "assigned_by_type"
    t.datetime "created_at", null: false
    t.string "domain", null: false
    t.text "reason"
    t.datetime "revoked_at"
    t.uuid "revoked_by_id"
    t.string "revoked_by_type"
    t.string "role", null: false
    t.datetime "updated_at", null: false
    t.index ["actor_type", "actor_id", "domain"], name: "idx_moderation_role_assignments_one_active_per_domain", unique: true, where: "(revoked_at IS NULL)"
    t.index ["domain", "role"], name: "idx_moderation_role_assignments_active_roles", where: "(revoked_at IS NULL)"
  end

  create_table "moderation_screenings", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.jsonb "hazards", default: {}, null: false
    t.integer "latency_ms"
    t.string "mode", null: false
    t.string "model", null: false
    t.boolean "override_locked", default: false, null: false
    t.string "policy_version", null: false
    t.string "provider", null: false
    t.integer "revision", null: false
    t.float "risk_score"
    t.jsonb "roll_metadata", default: {}, null: false
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.string "text_digest", null: false
    t.string "top_hazard"
    t.string "verdict", null: false
    t.index ["subject_type", "subject_id", "revision", "created_at"], name: "idx_moderation_screenings_subject_rev"
    t.index ["text_digest", "policy_version"], name: "idx_moderation_screenings_digest_policy"
  end

  create_table "moderation_signals", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "actor_id", null: false
    t.string "actor_kind", default: "human", null: false
    t.string "actor_type", null: false
    t.datetime "created_at", null: false
    t.uuid "decision_id"
    t.string "idempotency_key", null: false
    t.string "nuance_codes", default: [], null: false, array: true
    t.datetime "occurred_at", null: false
    t.uuid "reversal_of_signal_id"
    t.string "role", null: false
    t.string "severity", default: "none", null: false
    t.string "signal_kind", null: false
    t.string "subject_category", null: false
    t.uuid "subject_id", null: false
    t.string "subject_type", null: false
    t.datetime "transported_at"
    t.index ["actor_type", "actor_id", "role", "occurred_at"], name: "idx_moderation_signals_actor_role_time"
    t.index ["idempotency_key"], name: "idx_moderation_signals_idempotency", unique: true
    t.index ["transported_at"], name: "idx_moderation_signals_untransported", where: "(transported_at IS NULL)"
  end

  create_table "muggles", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "confirmation_sent_at", precision: nil
    t.string "confirmation_token"
    t.datetime "confirmed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "current_sign_in_at", precision: nil
    t.inet "current_sign_in_ip"
    t.string "email"
    t.string "encrypted_password", default: "", null: false
    t.datetime "last_sign_in_at", precision: nil
    t.inet "last_sign_in_ip"
    t.uuid "magician_id"
    t.uuid "purchase_id"
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["confirmation_token"], name: "index_muggles_on_confirmation_token", unique: true
    t.index ["email"], name: "index_muggles_on_email", unique: true
    t.index ["magician_id"], name: "index_muggles_on_magician_id"
    t.index ["purchase_id"], name: "index_muggles_on_purchase_id"
    t.index ["reset_password_token"], name: "index_muggles_on_reset_password_token", unique: true
  end

  create_table "paragraphs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.text "text"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "passkeys", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "external_id", null: false
    t.datetime "last_used_at"
    t.uuid "mage_id", null: false
    t.text "public_key", null: false
    t.bigint "sign_count", default: 0, null: false
    t.string "transports", default: [], null: false, array: true
    t.datetime "updated_at", null: false
    t.index ["external_id"], name: "index_passkeys_on_external_id", unique: true
    t.index ["mage_id"], name: "index_passkeys_on_mage_id"
  end

  create_table "purchased_books", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "book_id"
    t.datetime "created_at", precision: nil, null: false
    t.uuid "purchase_id"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["book_id"], name: "index_purchased_books_on_book_id"
    t.index ["purchase_id"], name: "index_purchased_books_on_purchase_id"
  end

  create_table "purchases", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "email"
    t.uuid "mage_id"
    t.uuid "magician_id"
    t.string "stripe_token"
    t.string "token"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["mage_id"], name: "index_purchases_on_mage_id"
  end

  create_table "scribes", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "confirmation_sent_at", precision: nil
    t.string "confirmation_token"
    t.datetime "confirmed_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "current_sign_in_at", precision: nil
    t.inet "current_sign_in_ip"
    t.string "email"
    t.string "encrypted_password", default: "", null: false
    t.datetime "last_sign_in_at", precision: nil
    t.inet "last_sign_in_ip"
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["confirmation_token"], name: "index_scribes_on_confirmation_token", unique: true
    t.index ["email"], name: "index_scribes_on_email", unique: true
    t.index ["reset_password_token"], name: "index_scribes_on_reset_password_token", unique: true
  end

  create_table "sections", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "heading"
    t.text "subheading"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "solid_queue_blocked_executions", force: :cascade do |t|
    t.string "concurrency_key", null: false
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["concurrency_key", "priority", "job_id"], name: "index_solid_queue_blocked_executions_for_release"
    t.index ["expires_at", "concurrency_key"], name: "index_solid_queue_blocked_executions_for_maintenance"
    t.index ["job_id"], name: "index_solid_queue_blocked_executions_on_job_id", unique: true
  end

  create_table "solid_queue_claimed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.bigint "process_id"
    t.index ["job_id"], name: "index_solid_queue_claimed_executions_on_job_id", unique: true
    t.index ["process_id", "job_id"], name: "index_solid_queue_claimed_executions_on_process_id_and_job_id"
  end

  create_table "solid_queue_failed_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "error"
    t.bigint "job_id", null: false
    t.index ["job_id"], name: "index_solid_queue_failed_executions_on_job_id", unique: true
  end

  create_table "solid_queue_jobs", force: :cascade do |t|
    t.string "active_job_id"
    t.text "arguments"
    t.string "class_name", null: false
    t.string "concurrency_key"
    t.datetime "created_at", null: false
    t.datetime "finished_at"
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at"
    t.datetime "updated_at", null: false
    t.index ["active_job_id"], name: "index_solid_queue_jobs_on_active_job_id"
    t.index ["class_name"], name: "index_solid_queue_jobs_on_class_name"
    t.index ["finished_at"], name: "index_solid_queue_jobs_on_finished_at"
    t.index ["queue_name", "finished_at"], name: "index_solid_queue_jobs_for_filtering"
    t.index ["scheduled_at", "finished_at"], name: "index_solid_queue_jobs_for_alerting"
  end

  create_table "solid_queue_pauses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "queue_name", null: false
    t.index ["queue_name"], name: "index_solid_queue_pauses_on_queue_name", unique: true
  end

  create_table "solid_queue_processes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "hostname"
    t.string "kind", null: false
    t.datetime "last_heartbeat_at", null: false
    t.text "metadata"
    t.string "name", null: false
    t.integer "pid", null: false
    t.bigint "supervisor_id"
    t.index ["last_heartbeat_at"], name: "index_solid_queue_processes_on_last_heartbeat_at"
    t.index ["name", "supervisor_id"], name: "index_solid_queue_processes_on_name_and_supervisor_id", unique: true
    t.index ["supervisor_id"], name: "index_solid_queue_processes_on_supervisor_id"
  end

  create_table "solid_queue_ready_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.index ["job_id"], name: "index_solid_queue_ready_executions_on_job_id", unique: true
    t.index ["priority", "job_id"], name: "index_solid_queue_poll_all"
    t.index ["queue_name", "priority", "job_id"], name: "index_solid_queue_poll_by_queue"
  end

  create_table "solid_queue_recurring_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.datetime "run_at", null: false
    t.string "task_key", null: false
    t.index ["job_id"], name: "index_solid_queue_recurring_executions_on_job_id", unique: true
    t.index ["task_key", "run_at"], name: "index_solid_queue_recurring_executions_on_task_key_and_run_at", unique: true
  end

  create_table "solid_queue_recurring_tasks", force: :cascade do |t|
    t.text "arguments"
    t.string "class_name"
    t.string "command", limit: 2048
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.integer "priority", default: 0
    t.string "queue_name"
    t.string "schedule", null: false
    t.boolean "static", default: true, null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_solid_queue_recurring_tasks_on_key", unique: true
    t.index ["static"], name: "index_solid_queue_recurring_tasks_on_static"
  end

  create_table "solid_queue_scheduled_executions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "job_id", null: false
    t.integer "priority", default: 0, null: false
    t.string "queue_name", null: false
    t.datetime "scheduled_at", null: false
    t.index ["job_id"], name: "index_solid_queue_scheduled_executions_on_job_id", unique: true
    t.index ["scheduled_at", "priority", "job_id"], name: "index_solid_queue_dispatch_all"
  end

  create_table "solid_queue_semaphores", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "expires_at", null: false
    t.string "key", null: false
    t.datetime "updated_at", null: false
    t.integer "value", default: 1, null: false
    t.index ["expires_at"], name: "index_solid_queue_semaphores_on_expires_at"
    t.index ["key", "value"], name: "index_solid_queue_semaphores_on_key_and_value"
    t.index ["key"], name: "index_solid_queue_semaphores_on_key", unique: true
  end

  create_table "table_of_contents", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.uuid "book_id"
    t.uuid "chapter_id"
    t.uuid "citation_id"
    t.datetime "created_at", precision: nil, null: false
    t.uuid "edition_id"
    t.integer "flags", default: 0, null: false
    t.integer "ordering"
    t.uuid "paragraph_id"
    t.uuid "section_id"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["book_id"], name: "index_table_of_contents_on_book_id"
    t.index ["chapter_id"], name: "index_table_of_contents_on_chapter_id"
    t.index ["citation_id"], name: "index_table_of_contents_on_citation_id"
    t.index ["edition_id"], name: "index_table_of_contents_on_edition_id"
    t.index ["paragraph_id"], name: "index_table_of_contents_on_paragraph_id"
    t.index ["section_id"], name: "index_table_of_contents_on_section_id"
  end

  create_table "tag_context_color_overrides", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "color", null: false
    t.datetime "created_at", null: false
    t.uuid "mage_id", null: false
    t.uuid "tag_context_id", null: false
    t.datetime "updated_at", null: false
    t.index ["mage_id", "tag_context_id"], name: "index_tag_context_color_overrides_on_mage_and_context", unique: true
    t.index ["tag_context_id"], name: "index_tag_context_color_overrides_on_tag_context_id"
  end

  create_table "tag_contexts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "color", null: false
    t.datetime "created_at", null: false
    t.string "kind", default: "user", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_tag_contexts_on_slug", unique: true
  end

  create_table "tag_proposals", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "mage_id", null: false
    t.string "moderation_status", default: "pending", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.uuid "tag_context_id"
    t.uuid "taggable_id", null: false
    t.string "taggable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["mage_id"], name: "index_tag_proposals_on_mage_id"
    t.index ["tag_context_id"], name: "index_tag_proposals_on_tag_context_id"
    t.index ["taggable_type", "taggable_id"], name: "index_tag_proposals_on_taggable"
  end

  create_table "taggings", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "mage_id"
    t.uuid "tag_id", null: false
    t.uuid "taggable_id", null: false
    t.string "taggable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["mage_id"], name: "index_taggings_on_mage_id"
    t.index ["tag_id", "taggable_type", "taggable_id"], name: "index_taggings_on_tag_id_and_taggable_type_and_taggable_id", unique: true
    t.index ["tag_id"], name: "index_taggings_on_tag_id"
    t.index ["taggable_type", "taggable_id"], name: "index_taggings_on_taggable"
  end

  create_table "tags", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "kind", default: "user", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.uuid "tag_context_id"
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_tags_on_unstyled_slug", unique: true, where: "(tag_context_id IS NULL)"
    t.index ["tag_context_id", "slug"], name: "index_tags_on_tag_context_id_and_slug", unique: true, where: "(tag_context_id IS NOT NULL)"
    t.index ["tag_context_id"], name: "index_tags_on_tag_context_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "ahoy_events", "ahoy_visits", column: "visit_id", on_delete: :cascade
  add_foreign_key "ahoy_events", "mages", column: "user_id", on_delete: :nullify
  add_foreign_key "ahoy_visits", "mages", column: "user_id", on_delete: :nullify
  add_foreign_key "card_function_assignments", "card_concepts"
  add_foreign_key "card_function_assignments", "card_functions"
  add_foreign_key "card_function_relations", "card_functions", column: "child_function_id"
  add_foreign_key "card_function_relations", "card_functions", column: "parent_function_id"
  add_foreign_key "card_inclusions", "cards"
  add_foreign_key "cards", "card_concepts"
  add_foreign_key "cards", "card_sets"
  add_foreign_key "editions", "books"
  add_foreign_key "format_sets", "card_sets"
  add_foreign_key "format_sets", "formats"
  add_foreign_key "identifiers", "mages"
  add_foreign_key "invitations", "mages"
  add_foreign_key "invitations", "mages", column: "inviter_id"
  add_foreign_key "invitations", "purchases"
  add_foreign_key "lists", "mages"
  add_foreign_key "moderation_annotations", "moderation_decisions", column: "source_decision_id", on_delete: :restrict
  add_foreign_key "moderation_appeals", "moderation_decisions", column: "resolution_decision_id", on_delete: :nullify
  add_foreign_key "moderation_appeals", "moderation_decisions", column: "target_decision_id", on_delete: :restrict
  add_foreign_key "moderation_decisions", "moderation_decisions", column: "supersedes_decision_id", on_delete: :nullify
  add_foreign_key "moderation_escalations", "moderation_decisions", column: "resolution_decision_id", on_delete: :nullify
  add_foreign_key "moderation_reports", "moderation_decisions", column: "resolution_decision_id", on_delete: :nullify
  add_foreign_key "moderation_signals", "moderation_decisions", column: "decision_id", on_delete: :nullify
  add_foreign_key "moderation_signals", "moderation_signals", column: "reversal_of_signal_id", on_delete: :nullify
  add_foreign_key "passkeys", "mages"
  add_foreign_key "purchased_books", "books"
  add_foreign_key "purchased_books", "purchases"
  add_foreign_key "purchases", "mages"
  add_foreign_key "solid_queue_blocked_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_claimed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_failed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_ready_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_recurring_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_scheduled_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "table_of_contents", "books"
  add_foreign_key "table_of_contents", "chapters"
  add_foreign_key "table_of_contents", "citations"
  add_foreign_key "table_of_contents", "editions"
  add_foreign_key "table_of_contents", "paragraphs"
  add_foreign_key "table_of_contents", "sections"
  add_foreign_key "tag_context_color_overrides", "mages"
  add_foreign_key "tag_context_color_overrides", "tag_contexts"
  add_foreign_key "tag_proposals", "mages"
  add_foreign_key "tag_proposals", "tag_contexts"
  add_foreign_key "taggings", "mages"
  add_foreign_key "taggings", "tags"
  add_foreign_key "tags", "tag_contexts"
end
