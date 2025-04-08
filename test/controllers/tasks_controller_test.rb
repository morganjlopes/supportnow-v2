require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task = tasks(:one)
  end

  test "should get index" do
    get tasks_url
    assert_response :success
  end

  test "should get new" do
    get new_task_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post tasks_url, params: { task: { autoaccept_users_limit: @task.autoaccept_users_limit, completed_at: @task.completed_at, completed_by_id: @task.completed_by_id, created_by_id: @task.created_by_id, description: @task.description, enable_autoaccept: @task.enable_autoaccept, enable_multiple_users: @task.enable_multiple_users, end_at: @task.end_at, financial_goal_in_dollars: @task.financial_goal_in_dollars, instructions: @task.instructions, name: @task.name, position: @task.position, priority: @task.priority, slug: @task.slug, start_at: @task.start_at, task_list_id: @task.task_list_id, task_type_id: @task.task_type_id, taskable_id: @task.taskable_id, taskable_type: @task.taskable_type, timezone: @task.timezone, uuid: @task.uuid, visibility: @task.visibility } }
    end

    assert_redirected_to task_url(Task.last)
  end

  test "should show task" do
    get task_url(@task)
    assert_response :success
  end

  test "should get edit" do
    get edit_task_url(@task)
    assert_response :success
  end

  test "should update task" do
    patch task_url(@task), params: { task: { autoaccept_users_limit: @task.autoaccept_users_limit, completed_at: @task.completed_at, completed_by_id: @task.completed_by_id, created_by_id: @task.created_by_id, description: @task.description, enable_autoaccept: @task.enable_autoaccept, enable_multiple_users: @task.enable_multiple_users, end_at: @task.end_at, financial_goal_in_dollars: @task.financial_goal_in_dollars, instructions: @task.instructions, name: @task.name, position: @task.position, priority: @task.priority, slug: @task.slug, start_at: @task.start_at, task_list_id: @task.task_list_id, task_type_id: @task.task_type_id, taskable_id: @task.taskable_id, taskable_type: @task.taskable_type, timezone: @task.timezone, uuid: @task.uuid, visibility: @task.visibility } }
    assert_redirected_to task_url(@task)
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end

    assert_redirected_to tasks_url
  end
end
