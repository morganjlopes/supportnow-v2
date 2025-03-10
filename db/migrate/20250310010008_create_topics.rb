class CreateTopics < ActiveRecord::Migration[8.0]
  def change
    create_table :topics do |t|
      t.string  :name
      t.string  :slug
      t.integer :position
      t.uuid    :uuid

      t.timestamps
    end

    add_reference :topics, :parent, index: true, foreign_key: { to_table: :topics }
  end
end
