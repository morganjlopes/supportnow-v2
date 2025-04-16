require "application_system_test_case"

class PaymentMethodsTest < ApplicationSystemTestCase
  setup do
    @payment_method = payment_methods(:one)
  end

  test "visiting the index" do
    visit payment_methods_url
    assert_selector "h1", text: "Payment methods"
  end

  test "should create payment method" do
    visit payment_methods_url
    click_on "New payment method"

    fill_in "Brand", with: @payment_method.brand
    fill_in "Created by", with: @payment_method.created_by_id
    fill_in "Deleted at", with: @payment_method.deleted_at
    fill_in "Exp month", with: @payment_method.exp_month
    fill_in "Exp year", with: @payment_method.exp_year
    check "Is active" if @payment_method.is_active
    check "Is default" if @payment_method.is_default
    fill_in "Last4", with: @payment_method.last4
    fill_in "Processor", with: @payment_method.processor
    fill_in "Processor customer", with: @payment_method.processor_customer_id
    fill_in "Processor payment method", with: @payment_method.processor_payment_method_id
    fill_in "User", with: @payment_method.user_id
    fill_in "Uuid", with: @payment_method.uuid
    click_on "Create Payment method"

    assert_text "Payment method was successfully created"
    click_on "Back"
  end

  test "should update Payment method" do
    visit payment_method_url(@payment_method)
    click_on "Edit this payment method", match: :first

    fill_in "Brand", with: @payment_method.brand
    fill_in "Created by", with: @payment_method.created_by_id
    fill_in "Deleted at", with: @payment_method.deleted_at.to_s
    fill_in "Exp month", with: @payment_method.exp_month
    fill_in "Exp year", with: @payment_method.exp_year
    check "Is active" if @payment_method.is_active
    check "Is default" if @payment_method.is_default
    fill_in "Last4", with: @payment_method.last4
    fill_in "Processor", with: @payment_method.processor
    fill_in "Processor customer", with: @payment_method.processor_customer_id
    fill_in "Processor payment method", with: @payment_method.processor_payment_method_id
    fill_in "User", with: @payment_method.user_id
    fill_in "Uuid", with: @payment_method.uuid
    click_on "Update Payment method"

    assert_text "Payment method was successfully updated"
    click_on "Back"
  end

  test "should destroy Payment method" do
    visit payment_method_url(@payment_method)
    click_on "Destroy this payment method", match: :first

    assert_text "Payment method was successfully destroyed"
  end
end
