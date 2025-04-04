require "test_helper"

class PathwayRunsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @pathway_run = pathway_runs(:one)
  end

  test "should get index" do
    get pathway_runs_url
    assert_response :success
  end

  test "should get new" do
    get new_pathway_run_url
    assert_response :success
  end

  test "should create pathway_run" do
    assert_difference("PathwayRun.count") do
      post pathway_runs_url, params: { pathway_run: { ahoy_visit_id: @pathway_run.ahoy_visit_id, completed_at: @pathway_run.completed_at, pathable_id: @pathway_run.pathable_id, pathable_type: @pathway_run.pathable_type, pathway_id: @pathway_run.pathway_id, started_at: @pathway_run.started_at, user_id: @pathway_run.user_id } }
    end

    assert_redirected_to pathway_run_url(PathwayRun.last)
  end

  test "should show pathway_run" do
    get pathway_run_url(@pathway_run)
    assert_response :success
  end

  test "should get edit" do
    get edit_pathway_run_url(@pathway_run)
    assert_response :success
  end

  test "should update pathway_run" do
    patch pathway_run_url(@pathway_run), params: { pathway_run: { ahoy_visit_id: @pathway_run.ahoy_visit_id, completed_at: @pathway_run.completed_at, pathable_id: @pathway_run.pathable_id, pathable_type: @pathway_run.pathable_type, pathway_id: @pathway_run.pathway_id, started_at: @pathway_run.started_at, user_id: @pathway_run.user_id } }
    assert_redirected_to pathway_run_url(@pathway_run)
  end

  test "should destroy pathway_run" do
    assert_difference("PathwayRun.count", -1) do
      delete pathway_run_url(@pathway_run)
    end

    assert_redirected_to pathway_runs_url
  end
end
