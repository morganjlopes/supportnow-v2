class CreateChats < ActiveRecord::Migration[8.0]
  def change
    create_table :chats do |t|
      t.references :chattable, polymorphic: true, index: true
      t.string     :name
      t.string     :slug
      t.uuid       :uuid
      t.integer    :visibility, default: 0

      t.timestamps
    end

    add_reference :chats, :created_by, index: true, foreign_key: { to_table: :users }
  end
end
