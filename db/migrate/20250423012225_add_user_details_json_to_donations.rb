class AddUserDetailsJsonToDonations < ActiveRecord::Migration[8.0]
  def change
    add_column :donations, :user_details_json, :jsonb
  end
end
