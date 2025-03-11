require "test_helper"

class SocialProfilesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @social_profile = social_profiles(:one)
  end

  test "should get index" do
    get social_profiles_url
    assert_response :success
  end

  test "should get new" do
    get new_social_profile_url
    assert_response :success
  end

  test "should create social_profile" do
    assert_difference("SocialProfile.count") do
      post social_profiles_url, params: { social_profile: { bio: @social_profile.bio, brand: @social_profile.brand, photo_url: @social_profile.photo_url, profilable_id: @social_profile.profilable_id, profilable_type: @social_profile.profilable_type, url: @social_profile.url, username: @social_profile.username } }
    end

    assert_redirected_to social_profile_url(SocialProfile.last)
  end

  test "should show social_profile" do
    get social_profile_url(@social_profile)
    assert_response :success
  end

  test "should get edit" do
    get edit_social_profile_url(@social_profile)
    assert_response :success
  end

  test "should update social_profile" do
    patch social_profile_url(@social_profile), params: { social_profile: { bio: @social_profile.bio, brand: @social_profile.brand, photo_url: @social_profile.photo_url, profilable_id: @social_profile.profilable_id, profilable_type: @social_profile.profilable_type, url: @social_profile.url, username: @social_profile.username } }
    assert_redirected_to social_profile_url(@social_profile)
  end

  test "should destroy social_profile" do
    assert_difference("SocialProfile.count", -1) do
      delete social_profile_url(@social_profile)
    end

    assert_redirected_to social_profiles_url
  end
end
