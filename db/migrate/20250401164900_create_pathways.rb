class CreatePathways < ActiveRecord::Migration[8.0]
  def change
    create_table :pathways do |t|
      t.string :name
      t.string :pathable_type
      t.text   :description
      t.string :slug
      t.uuid   :uuid

      t.timestamps
    end
  end
end
