class CreatePathwayRuns < ActiveRecord::Migration[8.0]
  def change
    create_table :pathway_runs do |t|
      t.references :pathable, polymorphic: true, null: false
      t.references :pathway,  null: false, foreign_key: true
      t.references :user,     null: false, foreign_key: true
      t.references :ahoy_visit, foreign_key: true
      t.datetime   :started_at
      t.datetime   :completed_at
      t.uuid       :uuid, default: -> { "gen_random_uuid()" }
      t.string     :slug

      t.timestamps
    end
  end
end
