require "application_system_test_case"

class RecurringSchedulesTest < ApplicationSystemTestCase
  setup do
    @recurring_schedule = recurring_schedules(:one)
  end

  test "visiting the index" do
    visit recurring_schedules_url
    assert_selector "h1", text: "Recurring schedules"
  end

  test "should create recurring schedule" do
    visit recurring_schedules_url
    click_on "New recurring schedule"

    fill_in "Created by", with: @recurring_schedule.created_by_id
    fill_in "Date of year", with: @recurring_schedule.date_of_year
    fill_in "Days of month", with: @recurring_schedule.days_of_month
    fill_in "Days of week", with: @recurring_schedule.days_of_week
    fill_in "End at", with: @recurring_schedule.end_at
    fill_in "Frequency", with: @recurring_schedule.frequency
    check "Is active" if @recurring_schedule.is_active
    fill_in "Kind", with: @recurring_schedule.kind
    fill_in "Last run at", with: @recurring_schedule.last_run_at
    fill_in "Meta data", with: @recurring_schedule.meta_data
    fill_in "Next run at", with: @recurring_schedule.next_run_at
    fill_in "Runs count", with: @recurring_schedule.runs_count
    fill_in "Runs limit", with: @recurring_schedule.runs_limit
    fill_in "Scheduleable", with: @recurring_schedule.scheduleable_id
    fill_in "Scheduleable type", with: @recurring_schedule.scheduleable_type
    fill_in "Scheduled from", with: @recurring_schedule.scheduled_from_id
    fill_in "Scheduled from type", with: @recurring_schedule.scheduled_from_type
    fill_in "Slug", with: @recurring_schedule.slug
    fill_in "Start at", with: @recurring_schedule.start_at
    fill_in "Timezone", with: @recurring_schedule.timezone
    fill_in "User", with: @recurring_schedule.user_id
    fill_in "Uuid", with: @recurring_schedule.uuid
    click_on "Create Recurring schedule"

    assert_text "Recurring schedule was successfully created"
    click_on "Back"
  end

  test "should update Recurring schedule" do
    visit recurring_schedule_url(@recurring_schedule)
    click_on "Edit this recurring schedule", match: :first

    fill_in "Created by", with: @recurring_schedule.created_by_id
    fill_in "Date of year", with: @recurring_schedule.date_of_year
    fill_in "Days of month", with: @recurring_schedule.days_of_month
    fill_in "Days of week", with: @recurring_schedule.days_of_week
    fill_in "End at", with: @recurring_schedule.end_at.to_s
    fill_in "Frequency", with: @recurring_schedule.frequency
    check "Is active" if @recurring_schedule.is_active
    fill_in "Kind", with: @recurring_schedule.kind
    fill_in "Last run at", with: @recurring_schedule.last_run_at.to_s
    fill_in "Meta data", with: @recurring_schedule.meta_data
    fill_in "Next run at", with: @recurring_schedule.next_run_at.to_s
    fill_in "Runs count", with: @recurring_schedule.runs_count
    fill_in "Runs limit", with: @recurring_schedule.runs_limit
    fill_in "Scheduleable", with: @recurring_schedule.scheduleable_id
    fill_in "Scheduleable type", with: @recurring_schedule.scheduleable_type
    fill_in "Scheduled from", with: @recurring_schedule.scheduled_from_id
    fill_in "Scheduled from type", with: @recurring_schedule.scheduled_from_type
    fill_in "Slug", with: @recurring_schedule.slug
    fill_in "Start at", with: @recurring_schedule.start_at.to_s
    fill_in "Timezone", with: @recurring_schedule.timezone
    fill_in "User", with: @recurring_schedule.user_id
    fill_in "Uuid", with: @recurring_schedule.uuid
    click_on "Update Recurring schedule"

    assert_text "Recurring schedule was successfully updated"
    click_on "Back"
  end

  test "should destroy Recurring schedule" do
    visit recurring_schedule_url(@recurring_schedule)
    click_on "Destroy this recurring schedule", match: :first

    assert_text "Recurring schedule was successfully destroyed"
  end
end
