class CreateEntities < ActiveRecord::Migration[8.0]
  def change
    create_table :entities do |t|
      t.string     :name
      t.string     :slug
      t.uuid       :uuid
      t.string     :website_url
      t.string     :contact_email
      t.string     :contact_phone
      t.integer    :employee_count

      t.timestamps
    end

    add_reference :entities, :parent, index: true, foreign_key: { to_table: :entities }
  end
end
