class CreateReminders < ActiveRecord::Migration[8.0]
  def change
    create_table :reminders do |t|
      t.references :remindable, polymorphic: true, null: false
      t.references :user, null: false, foreign_key: true
      t.string     :name
      t.datetime   :remind_at
      t.datetime   :sent_at
      t.datetime   :completed_at
      t.datetime   :dismissed_at
      t.datetime   :snoozed_at
      t.string     :slug
      t.uuid       :uuid, default: -> { "gen_random_uuid()" }

      t.timestamps
    end
  end
end
