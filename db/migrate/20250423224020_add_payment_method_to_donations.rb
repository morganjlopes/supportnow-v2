class AddPaymentMethodToDonations < ActiveRecord::Migration[8.0]
  def change
    add_reference :donations, :payment_method, foreign_key: true
  end
end
