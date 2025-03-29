class CreateWorkspaces < ActiveRecord::Migration[8.0]
  def change
    create_table :workspaces do |t|
      t.string   :name
      t.string   :slug
      t.integer  :urgency
      t.string   :how_did_you_hear_about_us
      t.boolean  :is_spam,     default: false
      t.datetime :archived_at, default: nil
      t.uuid     :uuid

      t.timestamps
    end

    add_reference :workspaces, :created_by,   index: true, foreign_key: { to_table: :users }
    add_reference :workspaces, :beneficiary,  index: true, foreign_key: { to_table: :users }
    add_reference :workspaces, :archived_by,  index: true, foreign_key: { to_table: :users }
    add_reference :workspaces, :duplicate_of, index: true, foreign_key: { to_table: :workspaces }
    add_reference :workspaces, :ahoy_visit,   index: true, foreign_key: true
  end
end
