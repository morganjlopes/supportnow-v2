require "application_system_test_case"

class DistributionsTest < ApplicationSystemTestCase
  setup do
    @distribution = distributions(:one)
  end

  test "visiting the index" do
    visit distributions_url
    assert_selector "h1", text: "Distributions"
  end

  test "should create distribution" do
    visit distributions_url
    click_on "New distribution"

    fill_in "Additional transfer fee in cents", with: @distribution.additional_transfer_fee_in_cents
    fill_in "Created by", with: @distribution.created_by_id
    fill_in "Currency code", with: @distribution.currency_code
    check "Include unsettled donations" if @distribution.include_unsettled_donations
    fill_in "Paid out at", with: @distribution.paid_out_at
    fill_in "Paid out by", with: @distribution.paid_out_by_id
    fill_in "Paid out in cents", with: @distribution.paid_out_in_cents
    fill_in "Paid out notes", with: @distribution.paid_out_notes
    fill_in "Paid out processor", with: @distribution.paid_out_processor_id
    fill_in "Paid out response json", with: @distribution.paid_out_response_json
    fill_in "Slug", with: @distribution.slug
    fill_in "Total fee in cents", with: @distribution.total_fee_in_cents
    fill_in "Transfer requested at", with: @distribution.transfer_requested_at
    fill_in "Transfer requested by", with: @distribution.transfer_requested_by_id
    fill_in "Transferred at", with: @distribution.transferred_at
    fill_in "Transferred by", with: @distribution.transferred_by_id
    fill_in "Transferred in cents", with: @distribution.transferred_in_cents
    fill_in "Transferred processor", with: @distribution.transferred_processor_id
    fill_in "Transferred response json", with: @distribution.transferred_response_json
    fill_in "Transferred to", with: @distribution.transferred_to_id
    fill_in "Unsettled donations fee in cents", with: @distribution.unsettled_donations_fee_in_cents
    fill_in "Uuid", with: @distribution.uuid
    check "Waive additional transfer fee" if @distribution.waive_additional_transfer_fee
    check "Waive unsettled donations fee" if @distribution.waive_unsettled_donations_fee
    click_on "Create Distribution"

    assert_text "Distribution was successfully created"
    click_on "Back"
  end

  test "should update Distribution" do
    visit distribution_url(@distribution)
    click_on "Edit this distribution", match: :first

    fill_in "Additional transfer fee in cents", with: @distribution.additional_transfer_fee_in_cents
    fill_in "Created by", with: @distribution.created_by_id
    fill_in "Currency code", with: @distribution.currency_code
    check "Include unsettled donations" if @distribution.include_unsettled_donations
    fill_in "Paid out at", with: @distribution.paid_out_at.to_s
    fill_in "Paid out by", with: @distribution.paid_out_by_id
    fill_in "Paid out in cents", with: @distribution.paid_out_in_cents
    fill_in "Paid out notes", with: @distribution.paid_out_notes
    fill_in "Paid out processor", with: @distribution.paid_out_processor_id
    fill_in "Paid out response json", with: @distribution.paid_out_response_json
    fill_in "Slug", with: @distribution.slug
    fill_in "Total fee in cents", with: @distribution.total_fee_in_cents
    fill_in "Transfer requested at", with: @distribution.transfer_requested_at.to_s
    fill_in "Transfer requested by", with: @distribution.transfer_requested_by_id
    fill_in "Transferred at", with: @distribution.transferred_at.to_s
    fill_in "Transferred by", with: @distribution.transferred_by_id
    fill_in "Transferred in cents", with: @distribution.transferred_in_cents
    fill_in "Transferred processor", with: @distribution.transferred_processor_id
    fill_in "Transferred response json", with: @distribution.transferred_response_json
    fill_in "Transferred to", with: @distribution.transferred_to_id
    fill_in "Unsettled donations fee in cents", with: @distribution.unsettled_donations_fee_in_cents
    fill_in "Uuid", with: @distribution.uuid
    check "Waive additional transfer fee" if @distribution.waive_additional_transfer_fee
    check "Waive unsettled donations fee" if @distribution.waive_unsettled_donations_fee
    click_on "Update Distribution"

    assert_text "Distribution was successfully updated"
    click_on "Back"
  end

  test "should destroy Distribution" do
    visit distribution_url(@distribution)
    click_on "Destroy this distribution", match: :first

    assert_text "Distribution was successfully destroyed"
  end
end
