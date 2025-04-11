class CreateDistributions < ActiveRecord::Migration[8.0]
  def change
    create_table :distributions do |t|
      t.references  :donatable,             polymorphic: true, index: true
      t.references  :created_by,            foreign_key: { to_table: :users }
      t.references  :transfer_requested_by, foreign_key: { to_table: :users }
      t.datetime    :transfer_requested_at
      
      t.references  :transferred_by,        foreign_key: { to_table: :users }
      t.references  :transferred_to,        foreign_key: { to_table: :users }
      t.datetime    :transferred_at
      t.integer     :transferred_in_cents
      t.string      :transferred_processor_id
      t.jsonb       :transferred_response_json
      
      t.datetime    :paid_out_at
      t.references  :paid_out_by,           foreign_key: { to_table: :users }
      t.integer     :paid_out_in_cents
      t.string      :paid_out_processor_id
      t.jsonb       :paid_out_response_json
      
      t.boolean     :include_unsettled_donations,   default: false
      t.boolean     :waive_unsettled_donations_fee, default: false
      t.boolean     :waive_additional_transfer_fee, default: false
      t.integer     :unsettled_donations_fee_in_cents
      t.integer     :additional_transfer_fee_in_cents
      
      t.string      :currency_code, default: "USD"
      t.uuid        :uuid, default: "gen_random_uuid()"
      t.string      :slug

      t.timestamps
    end
  end
end
