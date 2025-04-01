class CreateGroups < ActiveRecord::Migration[8.0]
  def change
    create_table :groups do |t|
      t.references :workspace, foreign_key: true
      t.string     :name
      t.text       :description
      t.string     :slug
      t.uuid       :uuid
      t.string     :color_hex
      t.integer    :position
      t.integer    :group_type, default: 0

      t.timestamps
    end

    add_reference :groups, :created_by, index: true, foreign_key: { to_table: :users }
  end
end
