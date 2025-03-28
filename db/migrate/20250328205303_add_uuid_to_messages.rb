class AddUuidToMessages < ActiveRecord::Migration[8.0]
  def change
    add_column :messages, :uuid, :uuid
    add_column :messages, :slug, :string
  end
end
