require "application_system_test_case"

class GiftCardsTest < ApplicationSystemTestCase
  setup do
    @gift_card = gift_cards(:one)
  end

  test "visiting the index" do
    visit gift_cards_url
    assert_selector "h1", text: "Gift cards"
  end

  test "should create gift card" do
    visit gift_cards_url
    click_on "New gift card"

    fill_in "Beneficiary", with: @gift_card.beneficiary_id
    fill_in "Claim url", with: @gift_card.claim_url
    fill_in "Claimed at", with: @gift_card.claimed_at
    fill_in "Claimed by", with: @gift_card.claimed_by_id
    fill_in "Created by", with: @gift_card.created_by_id
    fill_in "Currency code", with: @gift_card.currency_code
    fill_in "Current balance in cents", with: @gift_card.current_balance_in_cents
    fill_in "Delivery method", with: @gift_card.delivery_method
    fill_in "Donatable", with: @gift_card.donatable_id
    fill_in "Donation", with: @gift_card.donation_id
    fill_in "Expires at", with: @gift_card.expires_at
    fill_in "Merchant", with: @gift_card.merchant_id
    fill_in "Opening balance in cents", with: @gift_card.opening_balance_in_cents
    fill_in "Provider", with: @gift_card.provider
    fill_in "Provider metadata json", with: @gift_card.provider_metadata_json
    fill_in "Provider reference", with: @gift_card.provider_reference_id
    fill_in "Slug", with: @gift_card.slug
    fill_in "Status", with: @gift_card.status
    fill_in "Task type", with: @gift_card.task_type_id
    fill_in "Token", with: @gift_card.token
    fill_in "Uuid", with: @gift_card.uuid
    click_on "Create Gift card"

    assert_text "Gift card was successfully created"
    click_on "Back"
  end

  test "should update Gift card" do
    visit gift_card_url(@gift_card)
    click_on "Edit this gift card", match: :first

    fill_in "Beneficiary", with: @gift_card.beneficiary_id
    fill_in "Claim url", with: @gift_card.claim_url
    fill_in "Claimed at", with: @gift_card.claimed_at.to_s
    fill_in "Claimed by", with: @gift_card.claimed_by_id
    fill_in "Created by", with: @gift_card.created_by_id
    fill_in "Currency code", with: @gift_card.currency_code
    fill_in "Current balance in cents", with: @gift_card.current_balance_in_cents
    fill_in "Delivery method", with: @gift_card.delivery_method
    fill_in "Donatable", with: @gift_card.donatable_id
    fill_in "Donation", with: @gift_card.donation_id
    fill_in "Expires at", with: @gift_card.expires_at.to_s
    fill_in "Merchant", with: @gift_card.merchant_id
    fill_in "Opening balance in cents", with: @gift_card.opening_balance_in_cents
    fill_in "Provider", with: @gift_card.provider
    fill_in "Provider metadata json", with: @gift_card.provider_metadata_json
    fill_in "Provider reference", with: @gift_card.provider_reference_id
    fill_in "Slug", with: @gift_card.slug
    fill_in "Status", with: @gift_card.status
    fill_in "Task type", with: @gift_card.task_type_id
    fill_in "Token", with: @gift_card.token
    fill_in "Uuid", with: @gift_card.uuid
    click_on "Update Gift card"

    assert_text "Gift card was successfully updated"
    click_on "Back"
  end

  test "should destroy Gift card" do
    visit gift_card_url(@gift_card)
    click_on "Destroy this gift card", match: :first

    assert_text "Gift card was successfully destroyed"
  end
end
