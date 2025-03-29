require "test_helper"

class CampaignsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @campaign = campaigns(:one)
  end

  test "should get index" do
    get campaigns_url
    assert_response :success
  end

  test "should get new" do
    get new_campaign_url
    assert_response :success
  end

  test "should create campaign" do
    assert_difference("Campaign.count") do
      post campaigns_url, params: { campaign: { auto_accept_users: @campaign.auto_accept_users, base_donation_schedule_fee_in_dollars: @campaign.base_donation_schedule_fee_in_dollars, base_donation_schedule_fee_percentage: @campaign.base_donation_schedule_fee_percentage, base_donation_schedule_fee_type: @campaign.base_donation_schedule_fee_type, base_processing_fee_percentage: @campaign.base_processing_fee_percentage, base_roundup_percentage: @campaign.base_roundup_percentage, currency_code: @campaign.currency_code, default_donation_amount_in_dollars: @campaign.default_donation_amount_in_dollars, default_locale: @campaign.default_locale, default_timezone: @campaign.default_timezone, end_at: @campaign.end_at, financial_goal_in_dollars: @campaign.financial_goal_in_dollars, is_priority: @campaign.is_priority, name: @campaign.name, slug: @campaign.slug, start_at: @campaign.start_at, status: @campaign.status, uuid: @campaign.uuid, video_url: @campaign.video_url, visibility: @campaign.visibility } }
    end

    assert_redirected_to campaign_url(Campaign.last)
  end

  test "should show campaign" do
    get campaign_url(@campaign)
    assert_response :success
  end

  test "should get edit" do
    get edit_campaign_url(@campaign)
    assert_response :success
  end

  test "should update campaign" do
    patch campaign_url(@campaign), params: { campaign: { auto_accept_users: @campaign.auto_accept_users, base_donation_schedule_fee_in_dollars: @campaign.base_donation_schedule_fee_in_dollars, base_donation_schedule_fee_percentage: @campaign.base_donation_schedule_fee_percentage, base_donation_schedule_fee_type: @campaign.base_donation_schedule_fee_type, base_processing_fee_percentage: @campaign.base_processing_fee_percentage, base_roundup_percentage: @campaign.base_roundup_percentage, currency_code: @campaign.currency_code, default_donation_amount_in_dollars: @campaign.default_donation_amount_in_dollars, default_locale: @campaign.default_locale, default_timezone: @campaign.default_timezone, end_at: @campaign.end_at, financial_goal_in_dollars: @campaign.financial_goal_in_dollars, is_priority: @campaign.is_priority, name: @campaign.name, slug: @campaign.slug, start_at: @campaign.start_at, status: @campaign.status, uuid: @campaign.uuid, video_url: @campaign.video_url, visibility: @campaign.visibility } }
    assert_redirected_to campaign_url(@campaign)
  end

  test "should destroy campaign" do
    assert_difference("Campaign.count", -1) do
      delete campaign_url(@campaign)
    end

    assert_redirected_to campaigns_url
  end
end
