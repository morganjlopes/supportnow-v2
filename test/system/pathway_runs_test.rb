require "application_system_test_case"

class PathwayRunsTest < ApplicationSystemTestCase
  setup do
    @pathway_run = pathway_runs(:one)
  end

  test "visiting the index" do
    visit pathway_runs_url
    assert_selector "h1", text: "Pathway runs"
  end

  test "should create pathway run" do
    visit pathway_runs_url
    click_on "New pathway run"

    fill_in "Ahoy visit", with: @pathway_run.ahoy_visit_id
    fill_in "Completed at", with: @pathway_run.completed_at
    fill_in "Pathable", with: @pathway_run.pathable_id
    fill_in "Pathable type", with: @pathway_run.pathable_type
    fill_in "Pathway", with: @pathway_run.pathway_id
    fill_in "Started at", with: @pathway_run.started_at
    fill_in "User", with: @pathway_run.user_id
    click_on "Create Pathway run"

    assert_text "Pathway run was successfully created"
    click_on "Back"
  end

  test "should update Pathway run" do
    visit pathway_run_url(@pathway_run)
    click_on "Edit this pathway run", match: :first

    fill_in "Ahoy visit", with: @pathway_run.ahoy_visit_id
    fill_in "Completed at", with: @pathway_run.completed_at.to_s
    fill_in "Pathable", with: @pathway_run.pathable_id
    fill_in "Pathable type", with: @pathway_run.pathable_type
    fill_in "Pathway", with: @pathway_run.pathway_id
    fill_in "Started at", with: @pathway_run.started_at.to_s
    fill_in "User", with: @pathway_run.user_id
    click_on "Update Pathway run"

    assert_text "Pathway run was successfully updated"
    click_on "Back"
  end

  test "should destroy Pathway run" do
    visit pathway_run_url(@pathway_run)
    click_on "Destroy this pathway run", match: :first

    assert_text "Pathway run was successfully destroyed"
  end
end
