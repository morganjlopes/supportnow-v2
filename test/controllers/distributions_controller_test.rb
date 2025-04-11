require "test_helper"

class DistributionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @distribution = distributions(:one)
  end

  test "should get index" do
    get distributions_url
    assert_response :success
  end

  test "should get new" do
    get new_distribution_url
    assert_response :success
  end

  test "should create distribution" do
    assert_difference("Distribution.count") do
      post distributions_url, params: { distribution: { additional_transfer_fee_in_cents: @distribution.additional_transfer_fee_in_cents, created_by_id: @distribution.created_by_id, currency_code: @distribution.currency_code, include_unsettled_donations: @distribution.include_unsettled_donations, paid_out_at: @distribution.paid_out_at, paid_out_by_id: @distribution.paid_out_by_id, paid_out_in_cents: @distribution.paid_out_in_cents, paid_out_notes: @distribution.paid_out_notes, paid_out_processor_id: @distribution.paid_out_processor_id, paid_out_response_json: @distribution.paid_out_response_json, slug: @distribution.slug, total_fee_in_cents: @distribution.total_fee_in_cents, transfer_requested_at: @distribution.transfer_requested_at, transfer_requested_by_id: @distribution.transfer_requested_by_id, transferred_at: @distribution.transferred_at, transferred_by_id: @distribution.transferred_by_id, transferred_in_cents: @distribution.transferred_in_cents, transferred_processor_id: @distribution.transferred_processor_id, transferred_response_json: @distribution.transferred_response_json, transferred_to_id: @distribution.transferred_to_id, unsettled_donations_fee_in_cents: @distribution.unsettled_donations_fee_in_cents, uuid: @distribution.uuid, waive_additional_transfer_fee: @distribution.waive_additional_transfer_fee, waive_unsettled_donations_fee: @distribution.waive_unsettled_donations_fee } }
    end

    assert_redirected_to distribution_url(Distribution.last)
  end

  test "should show distribution" do
    get distribution_url(@distribution)
    assert_response :success
  end

  test "should get edit" do
    get edit_distribution_url(@distribution)
    assert_response :success
  end

  test "should update distribution" do
    patch distribution_url(@distribution), params: { distribution: { additional_transfer_fee_in_cents: @distribution.additional_transfer_fee_in_cents, created_by_id: @distribution.created_by_id, currency_code: @distribution.currency_code, include_unsettled_donations: @distribution.include_unsettled_donations, paid_out_at: @distribution.paid_out_at, paid_out_by_id: @distribution.paid_out_by_id, paid_out_in_cents: @distribution.paid_out_in_cents, paid_out_notes: @distribution.paid_out_notes, paid_out_processor_id: @distribution.paid_out_processor_id, paid_out_response_json: @distribution.paid_out_response_json, slug: @distribution.slug, total_fee_in_cents: @distribution.total_fee_in_cents, transfer_requested_at: @distribution.transfer_requested_at, transfer_requested_by_id: @distribution.transfer_requested_by_id, transferred_at: @distribution.transferred_at, transferred_by_id: @distribution.transferred_by_id, transferred_in_cents: @distribution.transferred_in_cents, transferred_processor_id: @distribution.transferred_processor_id, transferred_response_json: @distribution.transferred_response_json, transferred_to_id: @distribution.transferred_to_id, unsettled_donations_fee_in_cents: @distribution.unsettled_donations_fee_in_cents, uuid: @distribution.uuid, waive_additional_transfer_fee: @distribution.waive_additional_transfer_fee, waive_unsettled_donations_fee: @distribution.waive_unsettled_donations_fee } }
    assert_redirected_to distribution_url(@distribution)
  end

  test "should destroy distribution" do
    assert_difference("Distribution.count", -1) do
      delete distribution_url(@distribution)
    end

    assert_redirected_to distributions_url
  end
end
