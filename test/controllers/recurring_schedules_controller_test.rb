require "test_helper"

class RecurringSchedulesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @recurring_schedule = recurring_schedules(:one)
  end

  test "should get index" do
    get recurring_schedules_url
    assert_response :success
  end

  test "should get new" do
    get new_recurring_schedule_url
    assert_response :success
  end

  test "should create recurring_schedule" do
    assert_difference("RecurringSchedule.count") do
      post recurring_schedules_url, params: { recurring_schedule: { created_by_id: @recurring_schedule.created_by_id, date_of_year: @recurring_schedule.date_of_year, days_of_month: @recurring_schedule.days_of_month, days_of_week: @recurring_schedule.days_of_week, end_at: @recurring_schedule.end_at, frequency: @recurring_schedule.frequency, is_active: @recurring_schedule.is_active, kind: @recurring_schedule.kind, last_run_at: @recurring_schedule.last_run_at, meta_data: @recurring_schedule.meta_data, next_run_at: @recurring_schedule.next_run_at, runs_count: @recurring_schedule.runs_count, runs_limit: @recurring_schedule.runs_limit, scheduleable_id: @recurring_schedule.scheduleable_id, scheduleable_type: @recurring_schedule.scheduleable_type, scheduled_from_id: @recurring_schedule.scheduled_from_id, scheduled_from_type: @recurring_schedule.scheduled_from_type, slug: @recurring_schedule.slug, start_at: @recurring_schedule.start_at, timezone: @recurring_schedule.timezone, user_id: @recurring_schedule.user_id, uuid: @recurring_schedule.uuid } }
    end

    assert_redirected_to recurring_schedule_url(RecurringSchedule.last)
  end

  test "should show recurring_schedule" do
    get recurring_schedule_url(@recurring_schedule)
    assert_response :success
  end

  test "should get edit" do
    get edit_recurring_schedule_url(@recurring_schedule)
    assert_response :success
  end

  test "should update recurring_schedule" do
    patch recurring_schedule_url(@recurring_schedule), params: { recurring_schedule: { created_by_id: @recurring_schedule.created_by_id, date_of_year: @recurring_schedule.date_of_year, days_of_month: @recurring_schedule.days_of_month, days_of_week: @recurring_schedule.days_of_week, end_at: @recurring_schedule.end_at, frequency: @recurring_schedule.frequency, is_active: @recurring_schedule.is_active, kind: @recurring_schedule.kind, last_run_at: @recurring_schedule.last_run_at, meta_data: @recurring_schedule.meta_data, next_run_at: @recurring_schedule.next_run_at, runs_count: @recurring_schedule.runs_count, runs_limit: @recurring_schedule.runs_limit, scheduleable_id: @recurring_schedule.scheduleable_id, scheduleable_type: @recurring_schedule.scheduleable_type, scheduled_from_id: @recurring_schedule.scheduled_from_id, scheduled_from_type: @recurring_schedule.scheduled_from_type, slug: @recurring_schedule.slug, start_at: @recurring_schedule.start_at, timezone: @recurring_schedule.timezone, user_id: @recurring_schedule.user_id, uuid: @recurring_schedule.uuid } }
    assert_redirected_to recurring_schedule_url(@recurring_schedule)
  end

  test "should destroy recurring_schedule" do
    assert_difference("RecurringSchedule.count", -1) do
      delete recurring_schedule_url(@recurring_schedule)
    end

    assert_redirected_to recurring_schedules_url
  end
end
