class CreateCapabilities < ActiveRecord::Migration[8.0]
  def change
    create_table :capabilities do |t|
      t.string  :name
      t.integer :visibility
      t.jsonb   :applies_to, default: ['workspace']
      t.boolean :is_enabled, default: true
      t.integer :position
      t.string  :slug
      t.uuid    :uuid

      t.timestamps
    end

    add_reference :capabilities, :parent, index: true, foreign_key: { to_table: :capabilities }
  end
end
