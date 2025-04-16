require "test_helper"

class PaymentMethodsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @payment_method = payment_methods(:one)
  end

  test "should get index" do
    get payment_methods_url
    assert_response :success
  end

  test "should get new" do
    get new_payment_method_url
    assert_response :success
  end

  test "should create payment_method" do
    assert_difference("PaymentMethod.count") do
      post payment_methods_url, params: { payment_method: { brand: @payment_method.brand, created_by_id: @payment_method.created_by_id, deleted_at: @payment_method.deleted_at, exp_month: @payment_method.exp_month, exp_year: @payment_method.exp_year, is_active: @payment_method.is_active, is_default: @payment_method.is_default, last4: @payment_method.last4, processor: @payment_method.processor, processor_customer_id: @payment_method.processor_customer_id, processor_payment_method_id: @payment_method.processor_payment_method_id, user_id: @payment_method.user_id, uuid: @payment_method.uuid } }
    end

    assert_redirected_to payment_method_url(PaymentMethod.last)
  end

  test "should show payment_method" do
    get payment_method_url(@payment_method)
    assert_response :success
  end

  test "should get edit" do
    get edit_payment_method_url(@payment_method)
    assert_response :success
  end

  test "should update payment_method" do
    patch payment_method_url(@payment_method), params: { payment_method: { brand: @payment_method.brand, created_by_id: @payment_method.created_by_id, deleted_at: @payment_method.deleted_at, exp_month: @payment_method.exp_month, exp_year: @payment_method.exp_year, is_active: @payment_method.is_active, is_default: @payment_method.is_default, last4: @payment_method.last4, processor: @payment_method.processor, processor_customer_id: @payment_method.processor_customer_id, processor_payment_method_id: @payment_method.processor_payment_method_id, user_id: @payment_method.user_id, uuid: @payment_method.uuid } }
    assert_redirected_to payment_method_url(@payment_method)
  end

  test "should destroy payment_method" do
    assert_difference("PaymentMethod.count", -1) do
      delete payment_method_url(@payment_method)
    end

    assert_redirected_to payment_methods_url
  end
end
