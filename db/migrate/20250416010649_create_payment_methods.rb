class CreatePaymentMethods < ActiveRecord::Migration[8.0]
  def change
    create_table :payment_methods do |t|
      t.references :user,         null: false, foreign_key: true
      t.references :created_by,   null: false, foreign_key: { to_table: :users }
      t.string     :processor,    default: 'stripe'
      t.boolean    :is_default,   default: false
      t.boolean    :is_active,    default: true
      t.string     :payment_type, default: "card", null: false
      t.string     :processor_payment_method_id
      t.string     :processor_customer_id
      t.string     :brand
      t.string     :last4
      t.string     :exp_month
      t.string     :exp_year
      t.datetime   :deleted_at
      t.string     :slug
      t.uuid       :uuid, default: "gen_random_uuid()"

      t.timestamps
    end
  end
end
