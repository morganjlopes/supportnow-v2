require "test_helper"

class TaskOffersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task_offer = task_offers(:one)
  end

  test "should get index" do
    get task_offers_url
    assert_response :success
  end

  test "should get new" do
    get new_task_offer_url
    assert_response :success
  end

  test "should create task_offer" do
    assert_difference("TaskOffer.count") do
      post task_offers_url, params: { task_offer: { accepted_at: @task_offer.accepted_at, accepted_by_id: @task_offer.accepted_by_id, available_dates: @task_offer.available_dates, available_days: @task_offer.available_days, available_times: @task_offer.available_times, description: @task_offer.description, name: @task_offer.name, offerable_id: @task_offer.offerable_id, offerable_type: @task_offer.offerable_type, rejected_at: @task_offer.rejected_at, slug: @task_offer.slug, status: @task_offer.status, task_id: @task_offer.task_id, task_type_id: @task_offer.task_type_id, user_id: @task_offer.user_id, uuid: @task_offer.uuid } }
    end

    assert_redirected_to task_offer_url(TaskOffer.last)
  end

  test "should show task_offer" do
    get task_offer_url(@task_offer)
    assert_response :success
  end

  test "should get edit" do
    get edit_task_offer_url(@task_offer)
    assert_response :success
  end

  test "should update task_offer" do
    patch task_offer_url(@task_offer), params: { task_offer: { accepted_at: @task_offer.accepted_at, accepted_by_id: @task_offer.accepted_by_id, available_dates: @task_offer.available_dates, available_days: @task_offer.available_days, available_times: @task_offer.available_times, description: @task_offer.description, name: @task_offer.name, offerable_id: @task_offer.offerable_id, offerable_type: @task_offer.offerable_type, rejected_at: @task_offer.rejected_at, slug: @task_offer.slug, status: @task_offer.status, task_id: @task_offer.task_id, task_type_id: @task_offer.task_type_id, user_id: @task_offer.user_id, uuid: @task_offer.uuid } }
    assert_redirected_to task_offer_url(@task_offer)
  end

  test "should destroy task_offer" do
    assert_difference("TaskOffer.count", -1) do
      delete task_offer_url(@task_offer)
    end

    assert_redirected_to task_offers_url
  end
end
