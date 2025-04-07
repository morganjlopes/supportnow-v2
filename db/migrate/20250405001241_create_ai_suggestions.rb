class CreateAiSuggestions < ActiveRecord::Migration[8.0]
  def change
    create_table :ai_suggestions do |t|
      t.references :suggestable, polymorphic: true, null: false
      t.references :created_by,     foreign_key: { to_table: :users },          index: true
      t.references :parent,         foreign_key: { to_table: :ai_suggestions }, index: true
      t.string     :suggestable_attribute
      t.integer    :suggestion_type
      t.integer    :items_count
      t.string     :writing_style
      t.string     :ai_model
      t.text       :request_prompt
      t.datetime   :requested_at
      t.text       :response_content
      t.jsonb      :response_content_json
      t.decimal    :response_time_seconds
      t.datetime   :responded_at
      t.integer    :input_token_count
      t.integer    :output_token_count
      t.integer    :total_token_count
      t.uuid       :uuid
      t.string     :slug

      t.timestamps
    end
  end
end
