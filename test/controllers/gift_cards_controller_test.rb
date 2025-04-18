require "test_helper"

class GiftCardsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @gift_card = gift_cards(:one)
  end

  test "should get index" do
    get gift_cards_url
    assert_response :success
  end

  test "should get new" do
    get new_gift_card_url
    assert_response :success
  end

  test "should create gift_card" do
    assert_difference("GiftCard.count") do
      post gift_cards_url, params: { gift_card: { beneficiary_id: @gift_card.beneficiary_id, claim_url: @gift_card.claim_url, claimed_at: @gift_card.claimed_at, claimed_by_id: @gift_card.claimed_by_id, created_by_id: @gift_card.created_by_id, currency_code: @gift_card.currency_code, current_balance_in_cents: @gift_card.current_balance_in_cents, delivery_method: @gift_card.delivery_method, donatable_id: @gift_card.donatable_id, donation_id: @gift_card.donation_id, expires_at: @gift_card.expires_at, merchant_id: @gift_card.merchant_id, opening_balance_in_cents: @gift_card.opening_balance_in_cents, provider: @gift_card.provider, provider_metadata_json: @gift_card.provider_metadata_json, provider_reference_id: @gift_card.provider_reference_id, slug: @gift_card.slug, status: @gift_card.status, task_type_id: @gift_card.task_type_id, token: @gift_card.token, uuid: @gift_card.uuid } }
    end

    assert_redirected_to gift_card_url(GiftCard.last)
  end

  test "should show gift_card" do
    get gift_card_url(@gift_card)
    assert_response :success
  end

  test "should get edit" do
    get edit_gift_card_url(@gift_card)
    assert_response :success
  end

  test "should update gift_card" do
    patch gift_card_url(@gift_card), params: { gift_card: { beneficiary_id: @gift_card.beneficiary_id, claim_url: @gift_card.claim_url, claimed_at: @gift_card.claimed_at, claimed_by_id: @gift_card.claimed_by_id, created_by_id: @gift_card.created_by_id, currency_code: @gift_card.currency_code, current_balance_in_cents: @gift_card.current_balance_in_cents, delivery_method: @gift_card.delivery_method, donatable_id: @gift_card.donatable_id, donation_id: @gift_card.donation_id, expires_at: @gift_card.expires_at, merchant_id: @gift_card.merchant_id, opening_balance_in_cents: @gift_card.opening_balance_in_cents, provider: @gift_card.provider, provider_metadata_json: @gift_card.provider_metadata_json, provider_reference_id: @gift_card.provider_reference_id, slug: @gift_card.slug, status: @gift_card.status, task_type_id: @gift_card.task_type_id, token: @gift_card.token, uuid: @gift_card.uuid } }
    assert_redirected_to gift_card_url(@gift_card)
  end

  test "should destroy gift_card" do
    assert_difference("GiftCard.count", -1) do
      delete gift_card_url(@gift_card)
    end

    assert_redirected_to gift_cards_url
  end
end
