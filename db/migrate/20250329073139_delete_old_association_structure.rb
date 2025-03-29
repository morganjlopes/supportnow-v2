class DeleteOldAssociationStructure < ActiveRecord::Migration[8.0]
  def up
    drop_table :entity_locations
    drop_table :entity_topics
    drop_table :post_topics
  end

  def down
    create_table :entity_locations do |t|
      t.references :entity, null: false, foreign_key: true
      t.references :location, null: false, foreign_key: true

      t.timestamps
    end

    create_table :entity_topics do |t|
      t.references :entity, null: false, foreign_key: true
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end

    create_table :post_topics do |t|
      t.references :post, null: false, foreign_key: true
      t.references :topic, null: false, foreign_key: true

      t.timestamps
    end
  end
end
