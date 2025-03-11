require "application_system_test_case"

class SocialProfilesTest < ApplicationSystemTestCase
  setup do
    @social_profile = social_profiles(:one)
  end

  test "visiting the index" do
    visit social_profiles_url
    assert_selector "h1", text: "Social profiles"
  end

  test "should create social profile" do
    visit social_profiles_url
    click_on "New social profile"

    fill_in "Bio", with: @social_profile.bio
    fill_in "Brand", with: @social_profile.brand
    fill_in "Photo url", with: @social_profile.photo_url
    fill_in "Profilable", with: @social_profile.profilable_id
    fill_in "Profilable type", with: @social_profile.profilable_type
    fill_in "Url", with: @social_profile.url
    fill_in "Username", with: @social_profile.username
    click_on "Create Social profile"

    assert_text "Social profile was successfully created"
    click_on "Back"
  end

  test "should update Social profile" do
    visit social_profile_url(@social_profile)
    click_on "Edit this social profile", match: :first

    fill_in "Bio", with: @social_profile.bio
    fill_in "Brand", with: @social_profile.brand
    fill_in "Photo url", with: @social_profile.photo_url
    fill_in "Profilable", with: @social_profile.profilable_id
    fill_in "Profilable type", with: @social_profile.profilable_type
    fill_in "Url", with: @social_profile.url
    fill_in "Username", with: @social_profile.username
    click_on "Update Social profile"

    assert_text "Social profile was successfully updated"
    click_on "Back"
  end

  test "should destroy Social profile" do
    visit social_profile_url(@social_profile)
    click_on "Destroy this social profile", match: :first

    assert_text "Social profile was successfully destroyed"
  end
end
