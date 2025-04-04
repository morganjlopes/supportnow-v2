class CreatePathwayStepProgresses < ActiveRecord::Migration[8.0]
  def change
    create_table :pathway_step_progresses do |t|
      t.references :pathway_run,  null: false, foreign_key: true
      t.references :pathway_step, null: false, foreign_key: true
      t.references :ahoy_visit,                foreign_key: true
      t.integer    :position
      t.datetime   :started_at
      t.datetime   :skipped_at
      t.datetime   :completed_at

      t.timestamps
    end
  end
end
