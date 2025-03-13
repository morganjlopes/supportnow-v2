require "application_system_test_case"

class CapabilitiesTest < ApplicationSystemTestCase
  setup do
    @capability = capabilities(:one)
  end

  test "visiting the index" do
    visit capabilities_url
    assert_selector "h1", text: "Capabilities"
  end

  test "should create capability" do
    visit capabilities_url
    click_on "New capability"

    fill_in "Applies to", with: @capability.applies_to
    check "Is enabled" if @capability.is_enabled
    fill_in "Name", with: @capability.name
    fill_in "Position", with: @capability.position
    fill_in "Slug", with: @capability.slug
    fill_in "Uuid", with: @capability.uuid
    fill_in "Visibility", with: @capability.visibility
    click_on "Create Capability"

    assert_text "Capability was successfully created"
    click_on "Back"
  end

  test "should update Capability" do
    visit capability_url(@capability)
    click_on "Edit this capability", match: :first

    fill_in "Applies to", with: @capability.applies_to
    check "Is enabled" if @capability.is_enabled
    fill_in "Name", with: @capability.name
    fill_in "Position", with: @capability.position
    fill_in "Slug", with: @capability.slug
    fill_in "Uuid", with: @capability.uuid
    fill_in "Visibility", with: @capability.visibility
    click_on "Update Capability"

    assert_text "Capability was successfully updated"
    click_on "Back"
  end

  test "should destroy Capability" do
    visit capability_url(@capability)
    click_on "Destroy this capability", match: :first

    assert_text "Capability was successfully destroyed"
  end
end
