class CreateTaskLists < ActiveRecord::Migration[8.0]
  def change
    create_table :task_lists do |t|
      t.references :created_by, foreign_key: { to_table: :users }, index: true
      t.references :parent,     foreign_key: { to_table: :task_lists }, index: true
      t.references :listable, polymorphic: true, index: true
      t.string     :name
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
