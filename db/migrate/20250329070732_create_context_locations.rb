class CreateContextLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :context_locations do |t|
      t.references :context, polymorphic: true, null: false
      t.references :location, null: false, foreign_key: true

      t.timestamps
    end
  end
end
