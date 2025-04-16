require "application_system_test_case"

class MerchantsTest < ApplicationSystemTestCase
  setup do
    @merchant = merchants(:one)
  end

  test "visiting the index" do
    visit merchants_url
    assert_selector "h1", text: "Merchants"
  end

  test "should create merchant" do
    visit merchants_url
    click_on "New merchant"

    fill_in "Available cards json", with: @merchant.available_cards_json
    fill_in "Categories json", with: @merchant.categories_json
    fill_in "Description", with: @merchant.description
    check "Is active" if @merchant.is_active
    fill_in "Max card value", with: @merchant.max_card_value
    fill_in "Min card value", with: @merchant.min_card_value
    fill_in "Name", with: @merchant.name
    fill_in "Provider", with: @merchant.provider
    fill_in "Provider metadata json", with: @merchant.provider_metadata_json
    fill_in "Slug", with: @merchant.slug
    fill_in "Website url", with: @merchant.website_url
    click_on "Create Merchant"

    assert_text "Merchant was successfully created"
    click_on "Back"
  end

  test "should update Merchant" do
    visit merchant_url(@merchant)
    click_on "Edit this merchant", match: :first

    fill_in "Available cards json", with: @merchant.available_cards_json
    fill_in "Categories json", with: @merchant.categories_json
    fill_in "Description", with: @merchant.description
    check "Is active" if @merchant.is_active
    fill_in "Max card value", with: @merchant.max_card_value
    fill_in "Min card value", with: @merchant.min_card_value
    fill_in "Name", with: @merchant.name
    fill_in "Provider", with: @merchant.provider
    fill_in "Provider metadata json", with: @merchant.provider_metadata_json
    fill_in "Slug", with: @merchant.slug
    fill_in "Website url", with: @merchant.website_url
    click_on "Update Merchant"

    assert_text "Merchant was successfully updated"
    click_on "Back"
  end

  test "should destroy Merchant" do
    visit merchant_url(@merchant)
    click_on "Destroy this merchant", match: :first

    assert_text "Merchant was successfully destroyed"
  end
end
