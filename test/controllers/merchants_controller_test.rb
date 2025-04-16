require "test_helper"

class MerchantsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @merchant = merchants(:one)
  end

  test "should get index" do
    get merchants_url
    assert_response :success
  end

  test "should get new" do
    get new_merchant_url
    assert_response :success
  end

  test "should create merchant" do
    assert_difference("Merchant.count") do
      post merchants_url, params: { merchant: { available_cards_json: @merchant.available_cards_json, categories_json: @merchant.categories_json, description: @merchant.description, is_active: @merchant.is_active, max_card_value: @merchant.max_card_value, min_card_value: @merchant.min_card_value, name: @merchant.name, provider: @merchant.provider, provider_metadata_json: @merchant.provider_metadata_json, slug: @merchant.slug, website_url: @merchant.website_url } }
    end

    assert_redirected_to merchant_url(Merchant.last)
  end

  test "should show merchant" do
    get merchant_url(@merchant)
    assert_response :success
  end

  test "should get edit" do
    get edit_merchant_url(@merchant)
    assert_response :success
  end

  test "should update merchant" do
    patch merchant_url(@merchant), params: { merchant: { available_cards_json: @merchant.available_cards_json, categories_json: @merchant.categories_json, description: @merchant.description, is_active: @merchant.is_active, max_card_value: @merchant.max_card_value, min_card_value: @merchant.min_card_value, name: @merchant.name, provider: @merchant.provider, provider_metadata_json: @merchant.provider_metadata_json, slug: @merchant.slug, website_url: @merchant.website_url } }
    assert_redirected_to merchant_url(@merchant)
  end

  test "should destroy merchant" do
    assert_difference("Merchant.count", -1) do
      delete merchant_url(@merchant)
    end

    assert_redirected_to merchants_url
  end
end
