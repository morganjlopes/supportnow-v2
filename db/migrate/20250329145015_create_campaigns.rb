class CreateCampaigns < ActiveRecord::Migration[8.0]
  def change
    create_table :campaigns do |t|
      t.string   :name
      t.string   :slug
      t.uuid     :uuid
      
      t.integer  :status,           default: 0
      t.integer  :visibility,       default: 0
      t.boolean  :is_priority,      default: false
      t.string   :default_locale,   default: 'en'
      t.string   :default_timezone, default: 'UTC'
      t.string   :currency_code,    default: 'USD'
      t.datetime :start_at
      t.datetime :end_at

      t.decimal  :base_processing_fee_percentage
      t.decimal  :base_roundup_percentage
      t.decimal  :base_donation_schedule_fee_percentage
      t.decimal  :base_donation_schedule_fee_in_dollars
      t.integer  :base_donation_schedule_fee_type
      t.decimal  :default_donation_amount_in_dollars
      
      t.string   :video_url
      t.boolean  :auto_accept_users, default: false
      t.boolean  :enable_financial_goal
      t.decimal  :financial_goal_in_dollars
      t.datetime :archived_at

      t.timestamps
    end

    add_reference :campaigns, :workspace,     index: true, foreign_key: true
    add_reference :campaigns, :archived_by,   index: true, foreign_key: { to_table: :users }      
    add_reference :campaigns, :parent,        index: true, foreign_key: { to_table: :campaigns }
    add_reference :campaigns, :duplicate_of,  index: true, foreign_key: { to_table: :campaigns }
    add_reference :campaigns, :created_by,    index: true, foreign_key: { to_table: :users }
  end
end
