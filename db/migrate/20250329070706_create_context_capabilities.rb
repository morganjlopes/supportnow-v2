class CreateContextCapabilities < ActiveRecord::Migration[8.0]
  def change
    create_table :context_capabilities do |t|
      t.references :context, polymorphic: true, null: false
      t.references :capability, null: false, foreign_key: true

      t.timestamps
    end
  end
end
