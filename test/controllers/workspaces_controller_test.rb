require "test_helper"

class WorkspacesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @workspace = workspaces(:one)
  end

  test "should get index" do
    get workspaces_url
    assert_response :success
  end

  test "should get new" do
    get new_workspace_url
    assert_response :success
  end

  test "should create workspace" do
    assert_difference("Workspace.count") do
      post workspaces_url, params: { workspace: { archived_at: @workspace.archived_at, how_did_you_hear_about_us: @workspace.how_did_you_hear_about_us, is_spam: @workspace.is_spam, name: @workspace.name, slug: @workspace.slug, urgency: @workspace.urgency, uuid: @workspace.uuid } }
    end

    assert_redirected_to workspace_url(Workspace.last)
  end

  test "should show workspace" do
    get workspace_url(@workspace)
    assert_response :success
  end

  test "should get edit" do
    get edit_workspace_url(@workspace)
    assert_response :success
  end

  test "should update workspace" do
    patch workspace_url(@workspace), params: { workspace: { archived_at: @workspace.archived_at, how_did_you_hear_about_us: @workspace.how_did_you_hear_about_us, is_spam: @workspace.is_spam, name: @workspace.name, slug: @workspace.slug, urgency: @workspace.urgency, uuid: @workspace.uuid } }
    assert_redirected_to workspace_url(@workspace)
  end

  test "should destroy workspace" do
    assert_difference("Workspace.count", -1) do
      delete workspace_url(@workspace)
    end

    assert_redirected_to workspaces_url
  end
end
