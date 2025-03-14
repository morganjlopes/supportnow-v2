class CreateReactions < ActiveRecord::Migration[8.0]
  def change
    create_table :reactions do |t|
      t.references :reactable, polymorphic: true, null: false
      t.references :user,                         null: false, foreign_key: true
      t.string     :emoji
      t.string     :unified
      t.jsonb      :keywords

      t.timestamps
    end

    add_reference :reactions, :ahoy_visit
  end
end
