class AddStandardAttributesToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :first_name, :string
    add_column :users, :last_name,  :string
    add_column :users, :username,   :string
    add_column :users, :slug,       :string
    add_column :users, :uuid,       :uuid
    add_column :users, :is_admin,   :boolean, default: false
  end
end
