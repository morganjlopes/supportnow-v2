require "application_system_test_case"

class TasksTest < ApplicationSystemTestCase
  setup do
    @task = tasks(:one)
  end

  test "visiting the index" do
    visit tasks_url
    assert_selector "h1", text: "Tasks"
  end

  test "should create task" do
    visit tasks_url
    click_on "New task"

    fill_in "Autoaccept users limit", with: @task.autoaccept_users_limit
    fill_in "Completed at", with: @task.completed_at
    fill_in "Completed by", with: @task.completed_by_id
    fill_in "Created by", with: @task.created_by_id
    fill_in "Description", with: @task.description
    check "Enable autoaccept" if @task.enable_autoaccept
    check "Enable multiple users" if @task.enable_multiple_users
    fill_in "End at", with: @task.end_at
    fill_in "Financial goal in dollars", with: @task.financial_goal_in_dollars
    fill_in "Instructions", with: @task.instructions
    fill_in "Name", with: @task.name
    fill_in "Position", with: @task.position
    fill_in "Priority", with: @task.priority
    fill_in "Slug", with: @task.slug
    fill_in "Start at", with: @task.start_at
    fill_in "Task list", with: @task.task_list_id
    fill_in "Task type", with: @task.task_type_id
    fill_in "Taskable", with: @task.taskable_id
    fill_in "Taskable type", with: @task.taskable_type
    fill_in "Timezone", with: @task.timezone
    fill_in "Uuid", with: @task.uuid
    fill_in "Visibility", with: @task.visibility
    click_on "Create Task"

    assert_text "Task was successfully created"
    click_on "Back"
  end

  test "should update Task" do
    visit task_url(@task)
    click_on "Edit this task", match: :first

    fill_in "Autoaccept users limit", with: @task.autoaccept_users_limit
    fill_in "Completed at", with: @task.completed_at.to_s
    fill_in "Completed by", with: @task.completed_by_id
    fill_in "Created by", with: @task.created_by_id
    fill_in "Description", with: @task.description
    check "Enable autoaccept" if @task.enable_autoaccept
    check "Enable multiple users" if @task.enable_multiple_users
    fill_in "End at", with: @task.end_at.to_s
    fill_in "Financial goal in dollars", with: @task.financial_goal_in_dollars
    fill_in "Instructions", with: @task.instructions
    fill_in "Name", with: @task.name
    fill_in "Position", with: @task.position
    fill_in "Priority", with: @task.priority
    fill_in "Slug", with: @task.slug
    fill_in "Start at", with: @task.start_at.to_s
    fill_in "Task list", with: @task.task_list_id
    fill_in "Task type", with: @task.task_type_id
    fill_in "Taskable", with: @task.taskable_id
    fill_in "Taskable type", with: @task.taskable_type
    fill_in "Timezone", with: @task.timezone
    fill_in "Uuid", with: @task.uuid
    fill_in "Visibility", with: @task.visibility
    click_on "Update Task"

    assert_text "Task was successfully updated"
    click_on "Back"
  end

  test "should destroy Task" do
    visit task_url(@task)
    click_on "Destroy this task", match: :first

    assert_text "Task was successfully destroyed"
  end
end
