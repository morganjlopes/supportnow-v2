class CreateMerchants < ActiveRecord::Migration[8.0]
  def change
    create_table :merchants do |t|
      t.string  :name
      t.text    :description
      t.string  :website_url
      t.string  :provider,              default: 'gyft'
      t.jsonb   :provider_metadata_json
      t.jsonb   :available_cards_json
      t.jsonb   :categories_json
      t.integer :min_card_value
      t.integer :max_card_value
      t.boolean :is_active, default: false
      t.string  :slug

      t.timestamps
    end
  end
end
