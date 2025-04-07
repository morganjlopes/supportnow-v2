require "test_helper"

class AiSuggestionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @ai_suggestion = ai_suggestions(:one)
  end

  test "should get index" do
    get ai_suggestions_url
    assert_response :success
  end

  test "should get new" do
    get new_ai_suggestion_url
    assert_response :success
  end

  test "should create ai_suggestion" do
    assert_difference("AiSuggestion.count") do
      post ai_suggestions_url, params: { ai_suggestion: { ai_model: @ai_suggestion.ai_model, created_by_id: @ai_suggestion.created_by_id, input_token_count: @ai_suggestion.input_token_count, items_count: @ai_suggestion.items_count, output_token_count: @ai_suggestion.output_token_count, parent_id: @ai_suggestion.parent_id, request_prompt: @ai_suggestion.request_prompt, requested_at: @ai_suggestion.requested_at, responded_at: @ai_suggestion.responded_at, response_content: @ai_suggestion.response_content, response_content_json: @ai_suggestion.response_content_json, response_time_seconds: @ai_suggestion.response_time_seconds, slug: @ai_suggestion.slug, suggestable_attribute: @ai_suggestion.suggestable_attribute, suggestable_id: @ai_suggestion.suggestable_id, suggestable_type: @ai_suggestion.suggestable_type, suggestion_type: @ai_suggestion.suggestion_type, total_token_count: @ai_suggestion.total_token_count, uuid: @ai_suggestion.uuid, writing_style: @ai_suggestion.writing_style } }
    end

    assert_redirected_to ai_suggestion_url(AiSuggestion.last)
  end

  test "should show ai_suggestion" do
    get ai_suggestion_url(@ai_suggestion)
    assert_response :success
  end

  test "should get edit" do
    get edit_ai_suggestion_url(@ai_suggestion)
    assert_response :success
  end

  test "should update ai_suggestion" do
    patch ai_suggestion_url(@ai_suggestion), params: { ai_suggestion: { ai_model: @ai_suggestion.ai_model, created_by_id: @ai_suggestion.created_by_id, input_token_count: @ai_suggestion.input_token_count, items_count: @ai_suggestion.items_count, output_token_count: @ai_suggestion.output_token_count, parent_id: @ai_suggestion.parent_id, request_prompt: @ai_suggestion.request_prompt, requested_at: @ai_suggestion.requested_at, responded_at: @ai_suggestion.responded_at, response_content: @ai_suggestion.response_content, response_content_json: @ai_suggestion.response_content_json, response_time_seconds: @ai_suggestion.response_time_seconds, slug: @ai_suggestion.slug, suggestable_attribute: @ai_suggestion.suggestable_attribute, suggestable_id: @ai_suggestion.suggestable_id, suggestable_type: @ai_suggestion.suggestable_type, suggestion_type: @ai_suggestion.suggestion_type, total_token_count: @ai_suggestion.total_token_count, uuid: @ai_suggestion.uuid, writing_style: @ai_suggestion.writing_style } }
    assert_redirected_to ai_suggestion_url(@ai_suggestion)
  end

  test "should destroy ai_suggestion" do
    assert_difference("AiSuggestion.count", -1) do
      delete ai_suggestion_url(@ai_suggestion)
    end

    assert_redirected_to ai_suggestions_url
  end
end
