require "application_system_test_case"

class PathwaysTest < ApplicationSystemTestCase
  setup do
    @pathway = pathways(:one)
  end

  test "visiting the index" do
    visit pathways_url
    assert_selector "h1", text: "Pathways"
  end

  test "should create pathway" do
    visit pathways_url
    click_on "New pathway"

    fill_in "Description", with: @pathway.description
    fill_in "Name", with: @pathway.name
    fill_in "Pathable type", with: @pathway.pathable_type
    fill_in "Slug", with: @pathway.slug
    fill_in "Uuid", with: @pathway.uuid
    click_on "Create Pathway"

    assert_text "Pathway was successfully created"
    click_on "Back"
  end

  test "should update Pathway" do
    visit pathway_url(@pathway)
    click_on "Edit this pathway", match: :first

    fill_in "Description", with: @pathway.description
    fill_in "Name", with: @pathway.name
    fill_in "Pathable type", with: @pathway.pathable_type
    fill_in "Slug", with: @pathway.slug
    fill_in "Uuid", with: @pathway.uuid
    click_on "Update Pathway"

    assert_text "Pathway was successfully updated"
    click_on "Back"
  end

  test "should destroy Pathway" do
    visit pathway_url(@pathway)
    click_on "Destroy this pathway", match: :first

    assert_text "Pathway was successfully destroyed"
  end
end
