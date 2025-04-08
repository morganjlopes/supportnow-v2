require "application_system_test_case"

class TaskOffersTest < ApplicationSystemTestCase
  setup do
    @task_offer = task_offers(:one)
  end

  test "visiting the index" do
    visit task_offers_url
    assert_selector "h1", text: "Task offers"
  end

  test "should create task offer" do
    visit task_offers_url
    click_on "New task offer"

    fill_in "Accepted at", with: @task_offer.accepted_at
    fill_in "Accepted by", with: @task_offer.accepted_by_id
    fill_in "Available dates", with: @task_offer.available_dates
    fill_in "Available days", with: @task_offer.available_days
    fill_in "Available times", with: @task_offer.available_times
    fill_in "Description", with: @task_offer.description
    fill_in "Name", with: @task_offer.name
    fill_in "Offerable", with: @task_offer.offerable_id
    fill_in "Offerable type", with: @task_offer.offerable_type
    fill_in "Rejected at", with: @task_offer.rejected_at
    fill_in "Slug", with: @task_offer.slug
    fill_in "Status", with: @task_offer.status
    fill_in "Task", with: @task_offer.task_id
    fill_in "Task type", with: @task_offer.task_type_id
    fill_in "User", with: @task_offer.user_id
    fill_in "Uuid", with: @task_offer.uuid
    click_on "Create Task offer"

    assert_text "Task offer was successfully created"
    click_on "Back"
  end

  test "should update Task offer" do
    visit task_offer_url(@task_offer)
    click_on "Edit this task offer", match: :first

    fill_in "Accepted at", with: @task_offer.accepted_at.to_s
    fill_in "Accepted by", with: @task_offer.accepted_by_id
    fill_in "Available dates", with: @task_offer.available_dates
    fill_in "Available days", with: @task_offer.available_days
    fill_in "Available times", with: @task_offer.available_times
    fill_in "Description", with: @task_offer.description
    fill_in "Name", with: @task_offer.name
    fill_in "Offerable", with: @task_offer.offerable_id
    fill_in "Offerable type", with: @task_offer.offerable_type
    fill_in "Rejected at", with: @task_offer.rejected_at.to_s
    fill_in "Slug", with: @task_offer.slug
    fill_in "Status", with: @task_offer.status
    fill_in "Task", with: @task_offer.task_id
    fill_in "Task type", with: @task_offer.task_type_id
    fill_in "User", with: @task_offer.user_id
    fill_in "Uuid", with: @task_offer.uuid
    click_on "Update Task offer"

    assert_text "Task offer was successfully updated"
    click_on "Back"
  end

  test "should destroy Task offer" do
    visit task_offer_url(@task_offer)
    click_on "Destroy this task offer", match: :first

    assert_text "Task offer was successfully destroyed"
  end
end
