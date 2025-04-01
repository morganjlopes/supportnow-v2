require "test_helper"

class PathwayStepsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @pathway_step = pathway_steps(:one)
  end

  test "should get index" do
    get pathway_steps_url
    assert_response :success
  end

  test "should get new" do
    get new_pathway_step_url
    assert_response :success
  end

  test "should create pathway_step" do
    assert_difference("PathwayStep.count") do
      post pathway_steps_url, params: { pathway_step: { is_required: @pathway_step.is_required, name: @pathway_step.name, partial: @pathway_step.partial, pathway_id: @pathway_step.pathway_id, position: @pathway_step.position, progress_percentage: @pathway_step.progress_percentage, slug: @pathway_step.slug, uuid: @pathway_step.uuid } }
    end

    assert_redirected_to pathway_step_url(PathwayStep.last)
  end

  test "should show pathway_step" do
    get pathway_step_url(@pathway_step)
    assert_response :success
  end

  test "should get edit" do
    get edit_pathway_step_url(@pathway_step)
    assert_response :success
  end

  test "should update pathway_step" do
    patch pathway_step_url(@pathway_step), params: { pathway_step: { is_required: @pathway_step.is_required, name: @pathway_step.name, partial: @pathway_step.partial, pathway_id: @pathway_step.pathway_id, position: @pathway_step.position, progress_percentage: @pathway_step.progress_percentage, slug: @pathway_step.slug, uuid: @pathway_step.uuid } }
    assert_redirected_to pathway_step_url(@pathway_step)
  end

  test "should destroy pathway_step" do
    assert_difference("PathwayStep.count", -1) do
      delete pathway_step_url(@pathway_step)
    end

    assert_redirected_to pathway_steps_url
  end
end
