class CreateLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :locations do |t|
      t.string   :name
      t.string   :abbreviation
      t.integer  :location_type
      t.string   :slug
      t.uuid     :uuid

      t.timestamps
    end

    add_reference :locations, :parent, index: true, foreign_key: { to_table: :locations }
  end
end
