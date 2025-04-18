class CreateGiftCards < ActiveRecord::Migration[8.0]
  def change
    create_table :gift_cards do |t|
      t.references  :created_by,  null: false, foreign_key: { to_table: :users }
      t.references  :donation,    null: false, foreign_key: true
      t.references  :donatable,   polymorphic: true, index: true
      t.references  :beneficiary,              foreign_key: { to_table: :users }
      t.references  :merchant,                 foreign_key: true
      t.references  :task_type,                foreign_key: true
      t.references  :claimed_by,               foreign_key: { to_table: :users }
      t.string      :provider,        default: :gyft
      t.string      :delivery_method, default: 'email'
      t.string      :currency_code,   default: 'USD'
      t.string      :provider_reference_id
      t.jsonb       :provider_metadata_json
      t.datetime    :claimed_at
      t.string      :claim_url
      t.datetime    :expires_at
      t.string      :token
      t.integer     :opening_balance_in_cents
      t.integer     :current_balance_in_cents
      t.string      :status
      t.string      :slug
      t.uuid        :uuid, default: "gen_random_uuid()"

      t.timestamps
    end
  end
end
