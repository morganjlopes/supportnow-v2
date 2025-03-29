class CreateUserParticipations < ActiveRecord::Migration[8.0]
  def change
    create_table :user_participations do |t|
      t.references :participatable, polymorphic: true, null: false
      t.references :user, foreign_key: true
      t.jsonb      :invitation_details
      t.integer    :role,   default: 0
      t.integer    :status, default: 0
      t.datetime   :joined_at
      t.datetime   :last_read_at
      t.boolean    :is_muted_user,           default: false
      t.boolean    :is_muted_participatable, default: false

      t.timestamps
    end

    add_reference :user_participations, :created_by, index: true, foreign_key: { to_table: :users }
  end
end
