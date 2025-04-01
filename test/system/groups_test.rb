require "application_system_test_case"

class GroupsTest < ApplicationSystemTestCase
  setup do
    @group = groups(:one)
  end

  test "visiting the index" do
    visit groups_url
    assert_selector "h1", text: "Groups"
  end

  test "should create group" do
    visit groups_url
    click_on "New group"

    fill_in "Color hex", with: @group.color_hex
    fill_in "Description", with: @group.description
    fill_in "Group type", with: @group.group_type
    fill_in "Name", with: @group.name
    fill_in "Slug", with: @group.slug
    fill_in "Uuid", with: @group.uuid
    fill_in "Workspace", with: @group.workspace_id
    click_on "Create Group"

    assert_text "Group was successfully created"
    click_on "Back"
  end

  test "should update Group" do
    visit group_url(@group)
    click_on "Edit this group", match: :first

    fill_in "Color hex", with: @group.color_hex
    fill_in "Description", with: @group.description
    fill_in "Group type", with: @group.group_type
    fill_in "Name", with: @group.name
    fill_in "Slug", with: @group.slug
    fill_in "Uuid", with: @group.uuid
    fill_in "Workspace", with: @group.workspace_id
    click_on "Update Group"

    assert_text "Group was successfully updated"
    click_on "Back"
  end

  test "should destroy Group" do
    visit group_url(@group)
    click_on "Destroy this group", match: :first

    assert_text "Group was successfully destroyed"
  end
end
