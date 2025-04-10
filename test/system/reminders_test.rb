require "application_system_test_case"

class RemindersTest < ApplicationSystemTestCase
  setup do
    @reminder = reminders(:one)
  end

  test "visiting the index" do
    visit reminders_url
    assert_selector "h1", text: "Reminders"
  end

  test "should create reminder" do
    visit reminders_url
    click_on "New reminder"

    fill_in "Completed at", with: @reminder.completed_at
    fill_in "Dismissed at", with: @reminder.dismissed_at
    fill_in "Name", with: @reminder.name
    fill_in "Remind at", with: @reminder.remind_at
    fill_in "Remindable", with: @reminder.remindable_id
    fill_in "Remindable type", with: @reminder.remindable_type
    fill_in "Sent at", with: @reminder.sent_at
    fill_in "Slug", with: @reminder.slug
    fill_in "Snoozed at", with: @reminder.snoozed_at
    fill_in "User", with: @reminder.user_id
    fill_in "Uuid", with: @reminder.uuid
    click_on "Create Reminder"

    assert_text "Reminder was successfully created"
    click_on "Back"
  end

  test "should update Reminder" do
    visit reminder_url(@reminder)
    click_on "Edit this reminder", match: :first

    fill_in "Completed at", with: @reminder.completed_at.to_s
    fill_in "Dismissed at", with: @reminder.dismissed_at.to_s
    fill_in "Name", with: @reminder.name
    fill_in "Remind at", with: @reminder.remind_at.to_s
    fill_in "Remindable", with: @reminder.remindable_id
    fill_in "Remindable type", with: @reminder.remindable_type
    fill_in "Sent at", with: @reminder.sent_at.to_s
    fill_in "Slug", with: @reminder.slug
    fill_in "Snoozed at", with: @reminder.snoozed_at.to_s
    fill_in "User", with: @reminder.user_id
    fill_in "Uuid", with: @reminder.uuid
    click_on "Update Reminder"

    assert_text "Reminder was successfully updated"
    click_on "Back"
  end

  test "should destroy Reminder" do
    visit reminder_url(@reminder)
    click_on "Destroy this reminder", match: :first

    assert_text "Reminder was successfully destroyed"
  end
end
