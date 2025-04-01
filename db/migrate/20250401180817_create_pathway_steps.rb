class CreatePathwaySteps < ActiveRecord::Migration[8.0]
  def change
    create_table :pathway_steps do |t|
      t.references :pathway, null: false, foreign_key: true
      t.string     :name
      t.integer    :position
      t.string     :partial
      t.boolean    :is_required, default: false
      t.integer    :progress_percentage
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
