class CreateMerchantTaskTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :merchant_task_types do |t|
      t.references :merchant,  null: false, foreign_key: true
      t.references :task_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
