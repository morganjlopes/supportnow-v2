class CreateTaskTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :task_types do |t|
      t.string  :name
      t.integer :position
      t.boolean :is_public, default: true
      t.string  :slug
      t.uuid    :uuid

      t.timestamps
    end
  end
end
