require "test_helper"

class DonationsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @donation = donations(:one)
  end

  test "should get index" do
    get donations_url
    assert_response :success
  end

  test "should get new" do
    get new_donation_url
    assert_response :success
  end

  test "should create donation" do
    assert_difference("Donation.count") do
      post donations_url, params: { donation: { actual_gift_in_cents: @donation.actual_gift_in_cents, actual_processing_fees_in_cents: @donation.actual_processing_fees_in_cents, balance_transaction_processor_id: @donation.balance_transaction_processor_id, balance_transaction_processor_json: @donation.balance_transaction_processor_json, charge_processor_id: @donation.charge_processor_id, charged_at: @donation.charged_at, charged_in_cents: @donation.charged_in_cents, charged_processor_response_json: @donation.charged_processor_response_json, comment_id: @donation.comment_id, currency_code: @donation.currency_code, dedicated_to_id: @donation.dedicated_to_id, deleted_at: @donation.deleted_at, displayed_roundup_percentage: @donation.displayed_roundup_percentage, distribution_id: @donation.distribution_id, donatable_id: @donation.donatable_id, donatable_type: @donation.donatable_type, has_roundup: @donation.has_roundup, intended_gift_in_cents: @donation.intended_gift_in_cents, is_anonymous: @donation.is_anonymous, net_income_in_cents: @donation.net_income_in_cents, payment_intent_processor_id: @donation.payment_intent_processor_id, payment_intent_processor_json: @donation.payment_intent_processor_json, payment_method_processor_id: @donation.payment_method_processor_id, payment_method_processor_json: @donation.payment_method_processor_json, processing_fees_deducted_in_cents: @donation.processing_fees_deducted_in_cents, processor: @donation.processor, public_processing_fees_in_cents: @donation.public_processing_fees_in_cents, refund_processor_id: @donation.refund_processor_id, refund_processor_response_json: @donation.refund_processor_response_json, refunded_at: @donation.refunded_at, refunded_by_id: @donation.refunded_by_id, refunded_in_cents: @donation.refunded_in_cents, roundup_in_cents: @donation.roundup_in_cents, slug: @donation.slug, source_schedule_id: @donation.source_schedule_id, taskable_id: @donation.taskable_id, taskable_type: @donation.taskable_type, terms_accepted_at: @donation.terms_accepted_at, user_id: @donation.user_id, uuid: @donation.uuid } }
    end

    assert_redirected_to donation_url(Donation.last)
  end

  test "should show donation" do
    get donation_url(@donation)
    assert_response :success
  end

  test "should get edit" do
    get edit_donation_url(@donation)
    assert_response :success
  end

  test "should update donation" do
    patch donation_url(@donation), params: { donation: { actual_gift_in_cents: @donation.actual_gift_in_cents, actual_processing_fees_in_cents: @donation.actual_processing_fees_in_cents, balance_transaction_processor_id: @donation.balance_transaction_processor_id, balance_transaction_processor_json: @donation.balance_transaction_processor_json, charge_processor_id: @donation.charge_processor_id, charged_at: @donation.charged_at, charged_in_cents: @donation.charged_in_cents, charged_processor_response_json: @donation.charged_processor_response_json, comment_id: @donation.comment_id, currency_code: @donation.currency_code, dedicated_to_id: @donation.dedicated_to_id, deleted_at: @donation.deleted_at, displayed_roundup_percentage: @donation.displayed_roundup_percentage, distribution_id: @donation.distribution_id, donatable_id: @donation.donatable_id, donatable_type: @donation.donatable_type, has_roundup: @donation.has_roundup, intended_gift_in_cents: @donation.intended_gift_in_cents, is_anonymous: @donation.is_anonymous, net_income_in_cents: @donation.net_income_in_cents, payment_intent_processor_id: @donation.payment_intent_processor_id, payment_intent_processor_json: @donation.payment_intent_processor_json, payment_method_processor_id: @donation.payment_method_processor_id, payment_method_processor_json: @donation.payment_method_processor_json, processing_fees_deducted_in_cents: @donation.processing_fees_deducted_in_cents, processor: @donation.processor, public_processing_fees_in_cents: @donation.public_processing_fees_in_cents, refund_processor_id: @donation.refund_processor_id, refund_processor_response_json: @donation.refund_processor_response_json, refunded_at: @donation.refunded_at, refunded_by_id: @donation.refunded_by_id, refunded_in_cents: @donation.refunded_in_cents, roundup_in_cents: @donation.roundup_in_cents, slug: @donation.slug, source_schedule_id: @donation.source_schedule_id, taskable_id: @donation.taskable_id, taskable_type: @donation.taskable_type, terms_accepted_at: @donation.terms_accepted_at, user_id: @donation.user_id, uuid: @donation.uuid } }
    assert_redirected_to donation_url(@donation)
  end

  test "should destroy donation" do
    assert_difference("Donation.count", -1) do
      delete donation_url(@donation)
    end

    assert_redirected_to donations_url
  end
end
