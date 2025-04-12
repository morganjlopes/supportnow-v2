require "application_system_test_case"

class DonationsTest < ApplicationSystemTestCase
  setup do
    @donation = donations(:one)
  end

  test "visiting the index" do
    visit donations_url
    assert_selector "h1", text: "Donations"
  end

  test "should create donation" do
    visit donations_url
    click_on "New donation"

    fill_in "Actual gift in cents", with: @donation.actual_gift_in_cents
    fill_in "Actual processing fees in cents", with: @donation.actual_processing_fees_in_cents
    fill_in "Balance transaction processor", with: @donation.balance_transaction_processor_id
    fill_in "Balance transaction processor json", with: @donation.balance_transaction_processor_json
    fill_in "Charge processor", with: @donation.charge_processor_id
    fill_in "Charged at", with: @donation.charged_at
    fill_in "Charged in cents", with: @donation.charged_in_cents
    fill_in "Charged processor response json", with: @donation.charged_processor_response_json
    fill_in "Comment", with: @donation.comment_id
    fill_in "Currency code", with: @donation.currency_code
    fill_in "Dedicated to", with: @donation.dedicated_to_id
    fill_in "Deleted at", with: @donation.deleted_at
    fill_in "Displayed roundup percentage", with: @donation.displayed_roundup_percentage
    fill_in "Distribution", with: @donation.distribution_id
    fill_in "Donatable", with: @donation.donatable_id
    fill_in "Donatable type", with: @donation.donatable_type
    check "Has roundup" if @donation.has_roundup
    fill_in "Intended gift in cents", with: @donation.intended_gift_in_cents
    check "Is anonymous" if @donation.is_anonymous
    fill_in "Net income in cents", with: @donation.net_income_in_cents
    fill_in "Payment intent processor", with: @donation.payment_intent_processor_id
    fill_in "Payment intent processor json", with: @donation.payment_intent_processor_json
    fill_in "Payment method processor", with: @donation.payment_method_processor_id
    fill_in "Payment method processor json", with: @donation.payment_method_processor_json
    fill_in "Processing fees deducted in cents", with: @donation.processing_fees_deducted_in_cents
    fill_in "Processor", with: @donation.processor
    fill_in "Public processing fees in cents", with: @donation.public_processing_fees_in_cents
    fill_in "Refund processor", with: @donation.refund_processor_id
    fill_in "Refund processor response json", with: @donation.refund_processor_response_json
    fill_in "Refunded at", with: @donation.refunded_at
    fill_in "Refunded by", with: @donation.refunded_by_id
    fill_in "Refunded in cents", with: @donation.refunded_in_cents
    fill_in "Roundup in cents", with: @donation.roundup_in_cents
    fill_in "Slug", with: @donation.slug
    fill_in "Source schedule", with: @donation.source_schedule_id
    fill_in "Taskable", with: @donation.taskable_id
    fill_in "Taskable type", with: @donation.taskable_type
    fill_in "Terms accepted at", with: @donation.terms_accepted_at
    fill_in "User", with: @donation.user_id
    fill_in "Uuid", with: @donation.uuid
    click_on "Create Donation"

    assert_text "Donation was successfully created"
    click_on "Back"
  end

  test "should update Donation" do
    visit donation_url(@donation)
    click_on "Edit this donation", match: :first

    fill_in "Actual gift in cents", with: @donation.actual_gift_in_cents
    fill_in "Actual processing fees in cents", with: @donation.actual_processing_fees_in_cents
    fill_in "Balance transaction processor", with: @donation.balance_transaction_processor_id
    fill_in "Balance transaction processor json", with: @donation.balance_transaction_processor_json
    fill_in "Charge processor", with: @donation.charge_processor_id
    fill_in "Charged at", with: @donation.charged_at.to_s
    fill_in "Charged in cents", with: @donation.charged_in_cents
    fill_in "Charged processor response json", with: @donation.charged_processor_response_json
    fill_in "Comment", with: @donation.comment_id
    fill_in "Currency code", with: @donation.currency_code
    fill_in "Dedicated to", with: @donation.dedicated_to_id
    fill_in "Deleted at", with: @donation.deleted_at.to_s
    fill_in "Displayed roundup percentage", with: @donation.displayed_roundup_percentage
    fill_in "Distribution", with: @donation.distribution_id
    fill_in "Donatable", with: @donation.donatable_id
    fill_in "Donatable type", with: @donation.donatable_type
    check "Has roundup" if @donation.has_roundup
    fill_in "Intended gift in cents", with: @donation.intended_gift_in_cents
    check "Is anonymous" if @donation.is_anonymous
    fill_in "Net income in cents", with: @donation.net_income_in_cents
    fill_in "Payment intent processor", with: @donation.payment_intent_processor_id
    fill_in "Payment intent processor json", with: @donation.payment_intent_processor_json
    fill_in "Payment method processor", with: @donation.payment_method_processor_id
    fill_in "Payment method processor json", with: @donation.payment_method_processor_json
    fill_in "Processing fees deducted in cents", with: @donation.processing_fees_deducted_in_cents
    fill_in "Processor", with: @donation.processor
    fill_in "Public processing fees in cents", with: @donation.public_processing_fees_in_cents
    fill_in "Refund processor", with: @donation.refund_processor_id
    fill_in "Refund processor response json", with: @donation.refund_processor_response_json
    fill_in "Refunded at", with: @donation.refunded_at.to_s
    fill_in "Refunded by", with: @donation.refunded_by_id
    fill_in "Refunded in cents", with: @donation.refunded_in_cents
    fill_in "Roundup in cents", with: @donation.roundup_in_cents
    fill_in "Slug", with: @donation.slug
    fill_in "Source schedule", with: @donation.source_schedule_id
    fill_in "Taskable", with: @donation.taskable_id
    fill_in "Taskable type", with: @donation.taskable_type
    fill_in "Terms accepted at", with: @donation.terms_accepted_at.to_s
    fill_in "User", with: @donation.user_id
    fill_in "Uuid", with: @donation.uuid
    click_on "Update Donation"

    assert_text "Donation was successfully updated"
    click_on "Back"
  end

  test "should destroy Donation" do
    visit donation_url(@donation)
    click_on "Destroy this donation", match: :first

    assert_text "Donation was successfully destroyed"
  end
end
