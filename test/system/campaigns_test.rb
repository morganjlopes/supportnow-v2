require "application_system_test_case"

class CampaignsTest < ApplicationSystemTestCase
  setup do
    @campaign = campaigns(:one)
  end

  test "visiting the index" do
    visit campaigns_url
    assert_selector "h1", text: "Campaigns"
  end

  test "should create campaign" do
    visit campaigns_url
    click_on "New campaign"

    check "Auto accept users" if @campaign.auto_accept_users
    fill_in "Base donation schedule fee in dollars", with: @campaign.base_donation_schedule_fee_in_dollars
    fill_in "Base donation schedule fee percentage", with: @campaign.base_donation_schedule_fee_percentage
    fill_in "Base donation schedule fee type", with: @campaign.base_donation_schedule_fee_type
    fill_in "Base processing fee percentage", with: @campaign.base_processing_fee_percentage
    fill_in "Base roundup percentage", with: @campaign.base_roundup_percentage
    fill_in "Currency code", with: @campaign.currency_code
    fill_in "Default donation amount in dollars", with: @campaign.default_donation_amount_in_dollars
    fill_in "Default locale", with: @campaign.default_locale
    fill_in "Default timezone", with: @campaign.default_timezone
    fill_in "End at", with: @campaign.end_at
    fill_in "Financial goal in dollars", with: @campaign.financial_goal_in_dollars
    check "Is priority" if @campaign.is_priority
    fill_in "Name", with: @campaign.name
    fill_in "Slug", with: @campaign.slug
    fill_in "Start at", with: @campaign.start_at
    fill_in "Status", with: @campaign.status
    fill_in "Uuid", with: @campaign.uuid
    fill_in "Video url", with: @campaign.video_url
    fill_in "Visibility", with: @campaign.visibility
    click_on "Create Campaign"

    assert_text "Campaign was successfully created"
    click_on "Back"
  end

  test "should update Campaign" do
    visit campaign_url(@campaign)
    click_on "Edit this campaign", match: :first

    check "Auto accept users" if @campaign.auto_accept_users
    fill_in "Base donation schedule fee in dollars", with: @campaign.base_donation_schedule_fee_in_dollars
    fill_in "Base donation schedule fee percentage", with: @campaign.base_donation_schedule_fee_percentage
    fill_in "Base donation schedule fee type", with: @campaign.base_donation_schedule_fee_type
    fill_in "Base processing fee percentage", with: @campaign.base_processing_fee_percentage
    fill_in "Base roundup percentage", with: @campaign.base_roundup_percentage
    fill_in "Currency code", with: @campaign.currency_code
    fill_in "Default donation amount in dollars", with: @campaign.default_donation_amount_in_dollars
    fill_in "Default locale", with: @campaign.default_locale
    fill_in "Default timezone", with: @campaign.default_timezone
    fill_in "End at", with: @campaign.end_at.to_s
    fill_in "Financial goal in dollars", with: @campaign.financial_goal_in_dollars
    check "Is priority" if @campaign.is_priority
    fill_in "Name", with: @campaign.name
    fill_in "Slug", with: @campaign.slug
    fill_in "Start at", with: @campaign.start_at.to_s
    fill_in "Status", with: @campaign.status
    fill_in "Uuid", with: @campaign.uuid
    fill_in "Video url", with: @campaign.video_url
    fill_in "Visibility", with: @campaign.visibility
    click_on "Update Campaign"

    assert_text "Campaign was successfully updated"
    click_on "Back"
  end

  test "should destroy Campaign" do
    visit campaign_url(@campaign)
    click_on "Destroy this campaign", match: :first

    assert_text "Campaign was successfully destroyed"
  end
end
