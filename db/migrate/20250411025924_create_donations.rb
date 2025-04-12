class CreateDonations < ActiveRecord::Migration[8.0]
  def change
    create_table :donations do |t|
      t.references  :donatable,       polymorphic: true, null: false
      t.references  :taskable,        polymorphic: true
      t.references  :user,            foreign_key: true, null: false
      t.references  :distribution,    foreign_key: true
      t.references  :source_schedule, foreign_key: { to_table: :recurring_schedules }
      t.references  :comment,         foreign_key: { to_table: :messages }
      t.references  :dedicated_to,    foreign_key: { to_table: :users }

      t.string      :currency_code
      t.integer     :intended_gift_in_cents
      t.integer     :roundup_in_cents
      t.integer     :actual_gift_in_cents
      t.integer     :net_income_in_cents
      
      t.integer     :public_processing_fees_in_cents
      t.integer     :actual_processing_fees_in_cents
      t.integer     :processing_fees_deducted_in_cents

      t.integer     :charged_in_cents
      t.datetime    :charged_at
      t.string      :charge_processor_id
      t.jsonb       :charged_processor_response_json,    default: {}
      
      t.string      :payment_method_processor_id
      t.jsonb       :payment_method_processor_json,      default: {}
      t.string      :payment_intent_processor_id
      t.jsonb       :payment_intent_processor_json,      default: {}
      t.string      :balance_transaction_processor_id
      t.jsonb       :balance_transaction_processor_json, default: {}
      
      t.datetime    :refunded_at
      t.references  :refunded_by,                   foreign_key: { to_table: :users }
      t.integer     :refunded_in_cents
      t.jsonb       :refund_processor_response_json, default: {}
      t.string      :refund_processor_id

      t.integer     :processor,    default: 0
      t.boolean     :is_anonymous, default: false
      t.boolean     :has_roundup,  default: true
      t.decimal     :displayed_roundup_percentage
      t.uuid        :uuid, default: "gen_random_uuid()"
      t.string      :slug
      
      t.timestamps
    end
  end
end
