class CreateMessages < ActiveRecord::Migration[8.0]
  def change
    create_table :messages do |t|
      t.references :messageable, polymorphic: true, null: false
      t.references :user, null: false, foreign_key: true
      t.integer    :status,    default: 0
      t.boolean    :is_pinned, default: false

      t.timestamps
    end

    add_reference :messages, :parent, index: true, foreign_key: { to_table: :messages }
  end
end
