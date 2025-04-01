require "application_system_test_case"

class PathwayStepsTest < ApplicationSystemTestCase
  setup do
    @pathway_step = pathway_steps(:one)
  end

  test "visiting the index" do
    visit pathway_steps_url
    assert_selector "h1", text: "Pathway steps"
  end

  test "should create pathway step" do
    visit pathway_steps_url
    click_on "New pathway step"

    check "Is required" if @pathway_step.is_required
    fill_in "Name", with: @pathway_step.name
    fill_in "Partial", with: @pathway_step.partial
    fill_in "Pathway", with: @pathway_step.pathway_id
    fill_in "Position", with: @pathway_step.position
    fill_in "Progress percentage", with: @pathway_step.progress_percentage
    fill_in "Slug", with: @pathway_step.slug
    fill_in "Uuid", with: @pathway_step.uuid
    click_on "Create Pathway step"

    assert_text "Pathway step was successfully created"
    click_on "Back"
  end

  test "should update Pathway step" do
    visit pathway_step_url(@pathway_step)
    click_on "Edit this pathway step", match: :first

    check "Is required" if @pathway_step.is_required
    fill_in "Name", with: @pathway_step.name
    fill_in "Partial", with: @pathway_step.partial
    fill_in "Pathway", with: @pathway_step.pathway_id
    fill_in "Position", with: @pathway_step.position
    fill_in "Progress percentage", with: @pathway_step.progress_percentage
    fill_in "Slug", with: @pathway_step.slug
    fill_in "Uuid", with: @pathway_step.uuid
    click_on "Update Pathway step"

    assert_text "Pathway step was successfully updated"
    click_on "Back"
  end

  test "should destroy Pathway step" do
    visit pathway_step_url(@pathway_step)
    click_on "Destroy this pathway step", match: :first

    assert_text "Pathway step was successfully destroyed"
  end
end
