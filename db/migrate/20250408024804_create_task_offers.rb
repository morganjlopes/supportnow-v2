class CreateTaskOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :task_offers do |t|
      t.references :offerable,   index: true, polymorphic: true
      t.references :user,        index: true, foreign_key: true, null: false
      t.references :task,        index: true, foreign_key: true
      t.references :task_type,   index: true, foreign_key: true
      t.references :accepted_by, index: true, foreign_key: { to_table: :users }
      t.string     :name
      t.text       :description
      t.integer    :status,          default: 0
      t.text       :available_days,  array: true, default: []
      t.text       :available_times, array: true, default: []
      t.text       :available_dates, array: true, default: []
      t.datetime   :accepted_at
      t.datetime   :rejected_at
      t.string     :slug
      t.uuid       :uuid, default: "gen_random_uuid()"

      t.timestamps
    end
  end
end
