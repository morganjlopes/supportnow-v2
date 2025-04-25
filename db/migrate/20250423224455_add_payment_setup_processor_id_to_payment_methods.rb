class AddPaymentSetupProcessorIdToPaymentMethods < ActiveRecord::Migration[8.0]
  def change
    add_column :payment_methods, :payment_setup_processor_id, :string
    add_column :payment_methods, :payment_setup_processor_json, :jsonb
  end
end
