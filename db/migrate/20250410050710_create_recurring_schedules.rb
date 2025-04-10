class CreateRecurringSchedules < ActiveRecord::Migration[8.0]
  def change
    create_table :recurring_schedules do |t|
      t.references :scheduleable,   polymorphic: true, null: false
      t.references :scheduled_from, polymorphic: true
      t.references :user,                              null: false, foreign_key: true
      t.references :created_by,                        null: false, foreign_key: { to_table: :users }
      t.integer    :kind, null: false
      t.jsonb      :meta_data
      
      t.integer    :frequency,     null: false
      t.integer    :days_of_week,  array: true, default: []
      t.integer    :days_of_month, array: true, default: []
      t.date       :date_of_year

      t.datetime   :start_at
      t.datetime   :end_at
      t.datetime   :last_run_at
      t.datetime   :next_run_at
      t.integer    :runs_count
      t.integer    :runs_limit
      
      t.string     :timezone,  default: "UTC"
      t.boolean    :is_active, default: true
      t.uuid       :uuid,      default: "gen_random_uuid()"
      t.string     :slug

      t.timestamps
    end
  end
end
