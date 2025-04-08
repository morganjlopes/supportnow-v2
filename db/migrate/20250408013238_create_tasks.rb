class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.references :taskable, polymorphic: true,                               index: true
      t.references :task_type,              foreign_key: true,                 index: true
      t.references :task_list, null: false, foreign_key: true,                 index: true
      t.references :created_by,             foreign_key: { to_table: :users }, index: true
      t.references :completed_by,           foreign_key: { to_table: :users }, index: true
      t.integer    :visibility, default: 0
      t.string     :name
      t.datetime   :start_at
      t.datetime   :end_at
      t.datetime   :completed_at
      t.integer    :position
      t.integer    :priority,          default: 0
      t.boolean    :enable_autoaccept, default: true
      t.boolean    :enable_multiple_users
      t.integer    :autoaccept_users_limit, default: 1
      t.decimal    :financial_goal_in_dollars
      t.string     :timezone
      t.string     :slug
      t.uuid       :uuid

      t.timestamps
    end
  end
end
