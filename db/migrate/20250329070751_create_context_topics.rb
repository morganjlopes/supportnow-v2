class CreateContextTopics < ActiveRecord::Migration[8.0]
  def change
    create_table :context_topics do |t|
      t.references :context, polymorphic: true, null: false
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end
  end
end
