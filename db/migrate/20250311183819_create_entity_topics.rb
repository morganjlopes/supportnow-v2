class CreateEntityTopics < ActiveRecord::Migration[8.0]
  def change
    create_table :entity_topics do |t|
      t.references :entity, null: false, foreign_key: true
      t.references :topic,  null: false, foreign_key: true

      t.timestamps
    end
  end
end
