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

ActiveRecord::Schema[8.0].define(version: 2025_04_23_224455) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["record_type", "record_id", "name"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "addresses", force: :cascade do |t|
    t.string "street_line_1"
    t.string "street_line_2"
    t.string "city"
    t.string "state"
    t.string "zip_code"
    t.float "latitude"
    t.float "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ahoy_events", force: :cascade do |t|
    t.bigint "visit_id"
    t.bigint "user_id"
    t.string "name"
    t.jsonb "properties"
    t.datetime "time"
    t.index ["name", "time"], name: "index_ahoy_events_on_name_and_time"
    t.index ["properties"], name: "index_ahoy_events_on_properties", opclass: :jsonb_path_ops, using: :gin
    t.index ["user_id"], name: "index_ahoy_events_on_user_id"
    t.index ["visit_id"], name: "index_ahoy_events_on_visit_id"
  end

  create_table "ahoy_visits", force: :cascade do |t|
    t.string "visit_token"
    t.string "visitor_token"
    t.bigint "user_id"
    t.string "ip"
    t.text "user_agent"
    t.text "referrer"
    t.string "referring_domain"
    t.text "landing_page"
    t.string "browser"
    t.string "os"
    t.string "device_type"
    t.string "country"
    t.string "region"
    t.string "city"
    t.float "latitude"
    t.float "longitude"
    t.string "utm_source"
    t.string "utm_medium"
    t.string "utm_term"
    t.string "utm_content"
    t.string "utm_campaign"
    t.string "app_version"
    t.string "os_version"
    t.string "platform"
    t.datetime "started_at"
    t.index ["user_id"], name: "index_ahoy_visits_on_user_id"
    t.index ["visit_token"], name: "index_ahoy_visits_on_visit_token", unique: true
    t.index ["visitor_token", "started_at"], name: "index_ahoy_visits_on_visitor_token_and_started_at"
  end

  create_table "ai_suggestions", force: :cascade do |t|
    t.string "suggestable_type", null: false
    t.bigint "suggestable_id", null: false
    t.bigint "created_by_id"
    t.bigint "parent_id"
    t.string "suggestable_attribute"
    t.integer "suggestion_type"
    t.integer "items_count"
    t.string "writing_style"
    t.string "ai_model"
    t.text "request_prompt"
    t.datetime "requested_at"
    t.text "response_content"
    t.jsonb "response_content_json"
    t.decimal "response_time_seconds"
    t.datetime "responded_at"
    t.integer "input_token_count"
    t.integer "output_token_count"
    t.integer "total_token_count"
    t.uuid "uuid"
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_ai_suggestions_on_created_by_id"
    t.index ["parent_id"], name: "index_ai_suggestions_on_parent_id"
    t.index ["suggestable_type", "suggestable_id"], name: "index_ai_suggestions_on_suggestable"
  end

  create_table "audits", force: :cascade do |t|
    t.integer "auditable_id"
    t.string "auditable_type"
    t.integer "associated_id"
    t.string "associated_type"
    t.integer "user_id"
    t.string "user_type"
    t.string "username"
    t.string "action"
    t.jsonb "audited_changes"
    t.integer "version", default: 0
    t.string "comment"
    t.string "remote_address"
    t.string "request_uuid"
    t.datetime "created_at"
    t.index ["associated_type", "associated_id"], name: "associated_index"
    t.index ["auditable_type", "auditable_id", "version"], name: "auditable_index"
    t.index ["created_at"], name: "index_audits_on_created_at"
    t.index ["request_uuid"], name: "index_audits_on_request_uuid"
    t.index ["user_id", "user_type"], name: "user_index"
  end

  create_table "campaign_sections", force: :cascade do |t|
    t.bigint "campaign_id", null: false
    t.integer "visibility", default: 0
    t.string "name"
    t.integer "section_type", default: 0
    t.integer "section_size", default: 0
    t.boolean "is_pinned", default: false
    t.string "slug"
    t.uuid "uuid"
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by_id"
    t.text "scopes", array: true
    t.index ["campaign_id"], name: "index_campaign_sections_on_campaign_id"
    t.index ["created_by_id"], name: "index_campaign_sections_on_created_by_id"
  end

  create_table "campaigns", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.uuid "uuid"
    t.integer "status", default: 0
    t.integer "visibility", default: 0
    t.boolean "is_priority", default: false
    t.string "default_locale", default: "en"
    t.string "default_timezone", default: "UTC"
    t.string "currency_code", default: "USD"
    t.datetime "start_at"
    t.datetime "end_at"
    t.decimal "base_processing_fee_percentage"
    t.decimal "base_roundup_percentage"
    t.decimal "base_donation_schedule_fee_percentage"
    t.decimal "base_donation_schedule_fee_in_dollars"
    t.integer "base_donation_schedule_fee_type"
    t.decimal "default_donation_amount_in_dollars"
    t.string "video_url"
    t.boolean "auto_accept_users", default: false
    t.boolean "enable_financial_goal"
    t.decimal "financial_goal_in_dollars"
    t.datetime "archived_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "workspace_id"
    t.bigint "archived_by_id"
    t.bigint "parent_id"
    t.bigint "duplicate_of_id"
    t.bigint "created_by_id"
    t.bigint "template_campaign_id"
    t.index ["archived_by_id"], name: "index_campaigns_on_archived_by_id"
    t.index ["created_by_id"], name: "index_campaigns_on_created_by_id"
    t.index ["duplicate_of_id"], name: "index_campaigns_on_duplicate_of_id"
    t.index ["parent_id"], name: "index_campaigns_on_parent_id"
    t.index ["template_campaign_id"], name: "index_campaigns_on_template_campaign_id"
    t.index ["workspace_id"], name: "index_campaigns_on_workspace_id"
  end

  create_table "capabilities", force: :cascade do |t|
    t.string "name"
    t.integer "visibility"
    t.jsonb "applies_to", default: ["workspace"]
    t.boolean "is_enabled", default: true
    t.integer "position"
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.index ["parent_id"], name: "index_capabilities_on_parent_id"
  end

  create_table "chats", force: :cascade do |t|
    t.string "chattable_type"
    t.bigint "chattable_id"
    t.string "name"
    t.string "slug"
    t.uuid "uuid"
    t.integer "visibility", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by_id"
    t.index ["chattable_type", "chattable_id"], name: "index_chats_on_chattable"
    t.index ["created_by_id"], name: "index_chats_on_created_by_id"
  end

  create_table "context_capabilities", force: :cascade do |t|
    t.string "context_type", null: false
    t.bigint "context_id", null: false
    t.bigint "capability_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["capability_id"], name: "index_context_capabilities_on_capability_id"
    t.index ["context_type", "context_id"], name: "index_context_capabilities_on_context"
  end

  create_table "context_locations", force: :cascade do |t|
    t.string "context_type", null: false
    t.bigint "context_id", null: false
    t.bigint "location_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["context_type", "context_id"], name: "index_context_locations_on_context"
    t.index ["location_id"], name: "index_context_locations_on_location_id"
  end

  create_table "context_topics", force: :cascade do |t|
    t.string "context_type", null: false
    t.bigint "context_id", null: false
    t.bigint "topic_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["context_type", "context_id"], name: "index_context_topics_on_context"
    t.index ["topic_id"], name: "index_context_topics_on_topic_id"
  end

  create_table "distributions", force: :cascade do |t|
    t.bigint "created_by_id"
    t.bigint "transfer_requested_by_id"
    t.datetime "transfer_requested_at"
    t.bigint "transferred_by_id"
    t.bigint "transferred_to_id"
    t.datetime "transferred_at"
    t.integer "transferred_in_cents"
    t.string "transferred_processor_id"
    t.jsonb "transferred_response_json"
    t.datetime "paid_out_at"
    t.bigint "paid_out_by_id"
    t.integer "paid_out_in_cents"
    t.string "paid_out_processor_id"
    t.jsonb "paid_out_response_json"
    t.boolean "include_unsettled_donations", default: false
    t.boolean "waive_unsettled_donations_fee", default: false
    t.boolean "waive_additional_transfer_fee", default: false
    t.integer "unsettled_donations_fee_in_cents"
    t.integer "additional_transfer_fee_in_cents"
    t.integer "total_fee_in_cents"
    t.string "currency_code", default: "USD"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_distributions_on_created_by_id"
    t.index ["paid_out_by_id"], name: "index_distributions_on_paid_out_by_id"
    t.index ["transfer_requested_by_id"], name: "index_distributions_on_transfer_requested_by_id"
    t.index ["transferred_by_id"], name: "index_distributions_on_transferred_by_id"
    t.index ["transferred_to_id"], name: "index_distributions_on_transferred_to_id"
  end

  create_table "donations", force: :cascade do |t|
    t.string "donatable_type", null: false
    t.bigint "donatable_id", null: false
    t.string "taskable_type"
    t.bigint "taskable_id"
    t.bigint "user_id", null: false
    t.bigint "distribution_id"
    t.bigint "source_schedule_id"
    t.bigint "comment_id"
    t.bigint "dedicated_to_id"
    t.string "currency_code"
    t.integer "intended_gift_in_cents"
    t.integer "roundup_in_cents"
    t.integer "actual_gift_in_cents"
    t.integer "net_income_in_cents"
    t.integer "public_processing_fees_in_cents"
    t.integer "actual_processing_fees_in_cents"
    t.integer "processing_fees_deducted_in_cents"
    t.integer "charged_in_cents"
    t.datetime "charged_at"
    t.string "charge_processor_id"
    t.jsonb "charged_processor_response_json", default: {}
    t.string "payment_method_processor_id"
    t.jsonb "payment_method_processor_json", default: {}
    t.string "payment_intent_processor_id"
    t.jsonb "payment_intent_processor_json", default: {}
    t.string "balance_transaction_processor_id"
    t.jsonb "balance_transaction_processor_json", default: {}
    t.datetime "refunded_at"
    t.bigint "refunded_by_id"
    t.integer "refunded_in_cents"
    t.jsonb "refund_processor_response_json", default: {}
    t.string "refund_processor_id"
    t.integer "processor", default: 0
    t.boolean "is_anonymous", default: false
    t.boolean "has_roundup", default: true
    t.decimal "displayed_roundup_percentage"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "user_details_json"
    t.bigint "payment_method_id"
    t.index ["comment_id"], name: "index_donations_on_comment_id"
    t.index ["dedicated_to_id"], name: "index_donations_on_dedicated_to_id"
    t.index ["distribution_id"], name: "index_donations_on_distribution_id"
    t.index ["donatable_type", "donatable_id"], name: "index_donations_on_donatable"
    t.index ["payment_method_id"], name: "index_donations_on_payment_method_id"
    t.index ["refunded_by_id"], name: "index_donations_on_refunded_by_id"
    t.index ["source_schedule_id"], name: "index_donations_on_source_schedule_id"
    t.index ["taskable_type", "taskable_id"], name: "index_donations_on_taskable"
    t.index ["user_id"], name: "index_donations_on_user_id"
  end

  create_table "entities", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.uuid "uuid"
    t.string "website_url"
    t.string "contact_email"
    t.string "contact_phone"
    t.integer "employee_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.index ["parent_id"], name: "index_entities_on_parent_id"
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string "slug", null: false
    t.integer "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.string "scope"
    t.datetime "created_at"
    t.index ["slug", "sluggable_type", "scope"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_scope", unique: true
    t.index ["slug", "sluggable_type"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type"
    t.index ["sluggable_type", "sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_type_and_sluggable_id"
  end

  create_table "gift_cards", force: :cascade do |t|
    t.bigint "created_by_id", null: false
    t.bigint "donation_id", null: false
    t.string "donatable_type"
    t.bigint "donatable_id"
    t.bigint "beneficiary_id"
    t.bigint "merchant_id"
    t.bigint "task_type_id"
    t.bigint "claimed_by_id"
    t.string "provider", default: "gyft"
    t.string "delivery_method", default: "email"
    t.string "currency_code", default: "USD"
    t.string "provider_reference_id"
    t.jsonb "provider_metadata_json"
    t.datetime "claimed_at"
    t.string "claim_url"
    t.datetime "expires_at"
    t.string "token"
    t.integer "opening_balance_in_cents"
    t.integer "current_balance_in_cents"
    t.string "status"
    t.string "slug"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["beneficiary_id"], name: "index_gift_cards_on_beneficiary_id"
    t.index ["claimed_by_id"], name: "index_gift_cards_on_claimed_by_id"
    t.index ["created_by_id"], name: "index_gift_cards_on_created_by_id"
    t.index ["donatable_type", "donatable_id"], name: "index_gift_cards_on_donatable"
    t.index ["donation_id"], name: "index_gift_cards_on_donation_id"
    t.index ["merchant_id"], name: "index_gift_cards_on_merchant_id"
    t.index ["task_type_id"], name: "index_gift_cards_on_task_type_id"
  end

  create_table "groups", force: :cascade do |t|
    t.bigint "workspace_id"
    t.string "name"
    t.text "description"
    t.string "slug"
    t.uuid "uuid"
    t.string "color_hex"
    t.integer "position"
    t.integer "group_type", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by_id"
    t.index ["created_by_id"], name: "index_groups_on_created_by_id"
    t.index ["workspace_id"], name: "index_groups_on_workspace_id"
  end

  create_table "locations", force: :cascade do |t|
    t.string "name"
    t.string "abbreviation"
    t.integer "location_type"
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.index ["parent_id"], name: "index_locations_on_parent_id"
  end

  create_table "merchant_task_types", force: :cascade do |t|
    t.bigint "merchant_id", null: false
    t.bigint "task_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["merchant_id"], name: "index_merchant_task_types_on_merchant_id"
    t.index ["task_type_id"], name: "index_merchant_task_types_on_task_type_id"
  end

  create_table "merchants", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "website_url"
    t.string "provider"
    t.jsonb "provider_metadata_json"
    t.jsonb "available_cards_json"
    t.jsonb "categories_json"
    t.integer "min_card_value"
    t.integer "max_card_value"
    t.boolean "is_active", default: false
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "messages", force: :cascade do |t|
    t.string "messageable_type", null: false
    t.bigint "messageable_id", null: false
    t.bigint "user_id", null: false
    t.integer "status", default: 0
    t.boolean "is_pinned", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.uuid "uuid"
    t.string "slug"
    t.index ["messageable_type", "messageable_id"], name: "index_messages_on_messageable"
    t.index ["parent_id"], name: "index_messages_on_parent_id"
    t.index ["user_id"], name: "index_messages_on_user_id"
  end

  create_table "pathway_runs", force: :cascade do |t|
    t.string "pathable_type", null: false
    t.bigint "pathable_id", null: false
    t.bigint "pathway_id", null: false
    t.bigint "user_id", null: false
    t.bigint "ahoy_visit_id"
    t.datetime "started_at"
    t.datetime "completed_at"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ahoy_visit_id"], name: "index_pathway_runs_on_ahoy_visit_id"
    t.index ["pathable_type", "pathable_id"], name: "index_pathway_runs_on_pathable"
    t.index ["pathway_id"], name: "index_pathway_runs_on_pathway_id"
    t.index ["user_id"], name: "index_pathway_runs_on_user_id"
  end

  create_table "pathway_step_progresses", force: :cascade do |t|
    t.bigint "pathway_run_id", null: false
    t.bigint "pathway_step_id", null: false
    t.bigint "ahoy_visit_id"
    t.integer "position"
    t.datetime "started_at"
    t.datetime "skipped_at"
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ahoy_visit_id"], name: "index_pathway_step_progresses_on_ahoy_visit_id"
    t.index ["pathway_run_id"], name: "index_pathway_step_progresses_on_pathway_run_id"
    t.index ["pathway_step_id"], name: "index_pathway_step_progresses_on_pathway_step_id"
  end

  create_table "pathway_steps", force: :cascade do |t|
    t.bigint "pathway_id", null: false
    t.string "name"
    t.integer "position"
    t.string "partial"
    t.boolean "is_required", default: false
    t.integer "progress_percentage"
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pathway_id"], name: "index_pathway_steps_on_pathway_id"
  end

  create_table "pathways", force: :cascade do |t|
    t.string "name"
    t.string "pathable_type"
    t.text "description"
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "payment_methods", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "created_by_id", null: false
    t.string "processor", default: "stripe"
    t.boolean "is_default", default: false
    t.boolean "is_active", default: true
    t.string "payment_type", default: "card", null: false
    t.string "processor_payment_method_id"
    t.string "processor_customer_id"
    t.string "brand"
    t.string "last4"
    t.string "exp_month"
    t.string "exp_year"
    t.datetime "deleted_at"
    t.string "slug"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "payment_setup_processor_id"
    t.jsonb "payment_setup_processor_json"
    t.index ["created_by_id"], name: "index_payment_methods_on_created_by_id"
    t.index ["user_id"], name: "index_payment_methods_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.string "postable_type"
    t.bigint "postable_id"
    t.string "name"
    t.string "slug"
    t.uuid "uuid"
    t.integer "post_type", default: 0
    t.integer "visibility", default: 0
    t.boolean "is_pinned", default: false
    t.datetime "published_at"
    t.jsonb "tags", default: []
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.index ["parent_id"], name: "index_posts_on_parent_id"
    t.index ["postable_type", "postable_id"], name: "index_posts_on_postable"
  end

  create_table "reactions", force: :cascade do |t|
    t.string "reactable_type", null: false
    t.bigint "reactable_id", null: false
    t.bigint "user_id", null: false
    t.string "emoji"
    t.string "unified"
    t.jsonb "keywords"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "ahoy_visit_id"
    t.index ["ahoy_visit_id"], name: "index_reactions_on_ahoy_visit_id"
    t.index ["reactable_type", "reactable_id"], name: "index_reactions_on_reactable"
    t.index ["user_id"], name: "index_reactions_on_user_id"
  end

  create_table "recurring_schedules", force: :cascade do |t|
    t.string "scheduleable_type", null: false
    t.bigint "scheduleable_id", null: false
    t.string "scheduled_from_type"
    t.bigint "scheduled_from_id"
    t.bigint "user_id", null: false
    t.bigint "created_by_id", null: false
    t.integer "kind", null: false
    t.jsonb "meta_data"
    t.integer "frequency", null: false
    t.integer "days_of_week", default: [], array: true
    t.integer "days_of_month", default: [], array: true
    t.date "date_of_year"
    t.datetime "start_at"
    t.datetime "end_at"
    t.datetime "last_run_at"
    t.datetime "next_run_at"
    t.integer "runs_count"
    t.integer "runs_limit"
    t.string "timezone", default: "UTC"
    t.boolean "is_active", default: true
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.string "slug"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_recurring_schedules_on_created_by_id"
    t.index ["scheduleable_type", "scheduleable_id"], name: "index_recurring_schedules_on_scheduleable"
    t.index ["scheduled_from_type", "scheduled_from_id"], name: "index_recurring_schedules_on_scheduled_from"
    t.index ["user_id"], name: "index_recurring_schedules_on_user_id"
  end

  create_table "reminders", force: :cascade do |t|
    t.string "remindable_type", null: false
    t.bigint "remindable_id", null: false
    t.bigint "user_id", null: false
    t.string "name"
    t.datetime "remind_at"
    t.datetime "sent_at"
    t.datetime "completed_at"
    t.datetime "dismissed_at"
    t.datetime "snoozed_at"
    t.string "slug"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["remindable_type", "remindable_id"], name: "index_reminders_on_remindable"
    t.index ["user_id"], name: "index_reminders_on_user_id"
  end

  create_table "settings", force: :cascade do |t|
    t.string "var", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["var"], name: "index_settings_on_var", unique: true
  end

  create_table "social_profiles", force: :cascade do |t|
    t.string "profilable_type"
    t.bigint "profilable_id"
    t.integer "brand"
    t.string "url"
    t.text "bio"
    t.string "username"
    t.string "photo_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["profilable_type", "profilable_id"], name: "index_social_profiles_on_profilable"
  end

  create_table "task_lists", force: :cascade do |t|
    t.bigint "created_by_id"
    t.bigint "parent_id"
    t.string "listable_type"
    t.bigint "listable_id"
    t.string "name"
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_task_lists_on_created_by_id"
    t.index ["listable_type", "listable_id"], name: "index_task_lists_on_listable"
    t.index ["parent_id"], name: "index_task_lists_on_parent_id"
  end

  create_table "task_offers", force: :cascade do |t|
    t.string "offerable_type"
    t.bigint "offerable_id"
    t.bigint "user_id", null: false
    t.bigint "task_id"
    t.bigint "task_type_id"
    t.bigint "accepted_by_id"
    t.string "name"
    t.text "description"
    t.integer "status", default: 0
    t.text "available_days", default: [], array: true
    t.text "available_times", default: [], array: true
    t.text "available_dates", default: [], array: true
    t.datetime "accepted_at"
    t.datetime "rejected_at"
    t.string "slug"
    t.uuid "uuid", default: -> { "gen_random_uuid()" }
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["accepted_by_id"], name: "index_task_offers_on_accepted_by_id"
    t.index ["offerable_type", "offerable_id"], name: "index_task_offers_on_offerable"
    t.index ["task_id"], name: "index_task_offers_on_task_id"
    t.index ["task_type_id"], name: "index_task_offers_on_task_type_id"
    t.index ["user_id"], name: "index_task_offers_on_user_id"
  end

  create_table "task_types", force: :cascade do |t|
    t.string "name"
    t.integer "position"
    t.boolean "is_public", default: true
    t.string "slug"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tasks", force: :cascade do |t|
    t.string "taskable_type"
    t.bigint "taskable_id"
    t.bigint "task_type_id"
    t.bigint "task_list_id", null: false
    t.bigint "created_by_id"
    t.bigint "completed_by_id"
    t.integer "visibility", default: 0
    t.string "name"
    t.string "slug"
    t.datetime "start_at"
    t.datetime "end_at"
    t.datetime "completed_at"
    t.integer "position"
    t.integer "priority", default: 0
    t.boolean "enable_autoaccept", default: true
    t.boolean "enable_multiple_users"
    t.integer "autoaccept_users_limit", default: 1
    t.decimal "financial_goal_in_dollars"
    t.uuid "uuid"
    t.string "timezone"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["completed_by_id"], name: "index_tasks_on_completed_by_id"
    t.index ["created_by_id"], name: "index_tasks_on_created_by_id"
    t.index ["task_list_id"], name: "index_tasks_on_task_list_id"
    t.index ["task_type_id"], name: "index_tasks_on_task_type_id"
    t.index ["taskable_type", "taskable_id"], name: "index_tasks_on_taskable"
  end

  create_table "topics", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.integer "position"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "parent_id"
    t.index ["parent_id"], name: "index_topics_on_parent_id"
  end

  create_table "user_participations", force: :cascade do |t|
    t.string "participatable_type", null: false
    t.bigint "participatable_id", null: false
    t.bigint "user_id"
    t.jsonb "invitation_details"
    t.integer "role", default: 0
    t.integer "status", default: 0
    t.datetime "joined_at"
    t.datetime "last_read_at"
    t.boolean "is_muted_user", default: false
    t.boolean "is_muted_participatable", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by_id"
    t.index ["created_by_id"], name: "index_user_participations_on_created_by_id"
    t.index ["participatable_type", "participatable_id"], name: "index_user_participations_on_participatable"
    t.index ["user_id"], name: "index_user_participations_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.integer "failed_attempts", default: 0, null: false
    t.string "unlock_token"
    t.datetime "locked_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "username"
    t.string "slug"
    t.uuid "uuid"
    t.boolean "is_admin", default: false
    t.bigint "mailing_address_id"
    t.string "stripe_customer_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["mailing_address_id"], name: "index_users_on_mailing_address_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["unlock_token"], name: "index_users_on_unlock_token", unique: true
  end

  create_table "workspaces", force: :cascade do |t|
    t.string "name"
    t.string "slug"
    t.integer "urgency"
    t.string "how_did_you_hear_about_us"
    t.boolean "is_spam", default: false
    t.datetime "archived_at"
    t.uuid "uuid"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "created_by_id"
    t.bigint "beneficiary_id"
    t.bigint "archived_by_id"
    t.bigint "duplicate_of_id"
    t.bigint "ahoy_visit_id"
    t.index ["ahoy_visit_id"], name: "index_workspaces_on_ahoy_visit_id"
    t.index ["archived_by_id"], name: "index_workspaces_on_archived_by_id"
    t.index ["beneficiary_id"], name: "index_workspaces_on_beneficiary_id"
    t.index ["created_by_id"], name: "index_workspaces_on_created_by_id"
    t.index ["duplicate_of_id"], name: "index_workspaces_on_duplicate_of_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "ai_suggestions", "ai_suggestions", column: "parent_id"
  add_foreign_key "ai_suggestions", "users", column: "created_by_id"
  add_foreign_key "campaign_sections", "campaigns"
  add_foreign_key "campaign_sections", "users", column: "created_by_id"
  add_foreign_key "campaigns", "campaigns", column: "duplicate_of_id"
  add_foreign_key "campaigns", "campaigns", column: "parent_id"
  add_foreign_key "campaigns", "campaigns", column: "template_campaign_id"
  add_foreign_key "campaigns", "users", column: "archived_by_id"
  add_foreign_key "campaigns", "users", column: "created_by_id"
  add_foreign_key "campaigns", "workspaces"
  add_foreign_key "capabilities", "capabilities", column: "parent_id"
  add_foreign_key "chats", "users", column: "created_by_id"
  add_foreign_key "context_capabilities", "capabilities"
  add_foreign_key "context_locations", "locations"
  add_foreign_key "context_topics", "topics"
  add_foreign_key "distributions", "users", column: "created_by_id"
  add_foreign_key "distributions", "users", column: "paid_out_by_id"
  add_foreign_key "distributions", "users", column: "transfer_requested_by_id"
  add_foreign_key "distributions", "users", column: "transferred_by_id"
  add_foreign_key "distributions", "users", column: "transferred_to_id"
  add_foreign_key "donations", "distributions"
  add_foreign_key "donations", "messages", column: "comment_id"
  add_foreign_key "donations", "payment_methods"
  add_foreign_key "donations", "recurring_schedules", column: "source_schedule_id"
  add_foreign_key "donations", "users"
  add_foreign_key "donations", "users", column: "dedicated_to_id"
  add_foreign_key "donations", "users", column: "refunded_by_id"
  add_foreign_key "entities", "entities", column: "parent_id"
  add_foreign_key "gift_cards", "donations"
  add_foreign_key "gift_cards", "merchants"
  add_foreign_key "gift_cards", "task_types"
  add_foreign_key "gift_cards", "users", column: "beneficiary_id"
  add_foreign_key "gift_cards", "users", column: "claimed_by_id"
  add_foreign_key "gift_cards", "users", column: "created_by_id"
  add_foreign_key "groups", "users", column: "created_by_id"
  add_foreign_key "groups", "workspaces"
  add_foreign_key "locations", "locations", column: "parent_id"
  add_foreign_key "merchant_task_types", "merchants"
  add_foreign_key "merchant_task_types", "task_types"
  add_foreign_key "messages", "messages", column: "parent_id"
  add_foreign_key "messages", "users"
  add_foreign_key "pathway_runs", "ahoy_visits"
  add_foreign_key "pathway_runs", "pathways"
  add_foreign_key "pathway_runs", "users"
  add_foreign_key "pathway_step_progresses", "ahoy_visits"
  add_foreign_key "pathway_step_progresses", "pathway_runs"
  add_foreign_key "pathway_step_progresses", "pathway_steps"
  add_foreign_key "pathway_steps", "pathways"
  add_foreign_key "payment_methods", "users"
  add_foreign_key "payment_methods", "users", column: "created_by_id"
  add_foreign_key "posts", "posts", column: "parent_id"
  add_foreign_key "reactions", "users"
  add_foreign_key "recurring_schedules", "users"
  add_foreign_key "recurring_schedules", "users", column: "created_by_id"
  add_foreign_key "reminders", "users"
  add_foreign_key "task_lists", "task_lists", column: "parent_id"
  add_foreign_key "task_lists", "users", column: "created_by_id"
  add_foreign_key "task_offers", "task_types"
  add_foreign_key "task_offers", "tasks"
  add_foreign_key "task_offers", "users"
  add_foreign_key "task_offers", "users", column: "accepted_by_id"
  add_foreign_key "tasks", "task_lists"
  add_foreign_key "tasks", "task_types"
  add_foreign_key "tasks", "users", column: "completed_by_id"
  add_foreign_key "tasks", "users", column: "created_by_id"
  add_foreign_key "topics", "topics", column: "parent_id"
  add_foreign_key "user_participations", "users"
  add_foreign_key "user_participations", "users", column: "created_by_id"
  add_foreign_key "users", "addresses", column: "mailing_address_id"
  add_foreign_key "workspaces", "ahoy_visits"
  add_foreign_key "workspaces", "users", column: "archived_by_id"
  add_foreign_key "workspaces", "users", column: "beneficiary_id"
  add_foreign_key "workspaces", "users", column: "created_by_id"
  add_foreign_key "workspaces", "workspaces", column: "duplicate_of_id"
end
