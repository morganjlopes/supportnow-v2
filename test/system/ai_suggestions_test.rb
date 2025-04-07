require "application_system_test_case"

class AiSuggestionsTest < ApplicationSystemTestCase
  setup do
    @ai_suggestion = ai_suggestions(:one)
  end

  test "visiting the index" do
    visit ai_suggestions_url
    assert_selector "h1", text: "Ai suggestions"
  end

  test "should create ai suggestion" do
    visit ai_suggestions_url
    click_on "New ai suggestion"

    fill_in "Ai model", with: @ai_suggestion.ai_model
    fill_in "Created by", with: @ai_suggestion.created_by_id
    fill_in "Input token count", with: @ai_suggestion.input_token_count
    fill_in "Items count", with: @ai_suggestion.items_count
    fill_in "Output token count", with: @ai_suggestion.output_token_count
    fill_in "Parent", with: @ai_suggestion.parent_id
    fill_in "Request prompt", with: @ai_suggestion.request_prompt
    fill_in "Requested at", with: @ai_suggestion.requested_at
    fill_in "Responded at", with: @ai_suggestion.responded_at
    fill_in "Response content", with: @ai_suggestion.response_content
    fill_in "Response content json", with: @ai_suggestion.response_content_json
    fill_in "Response time seconds", with: @ai_suggestion.response_time_seconds
    fill_in "Slug", with: @ai_suggestion.slug
    fill_in "Suggestable attribute", with: @ai_suggestion.suggestable_attribute
    fill_in "Suggestable", with: @ai_suggestion.suggestable_id
    fill_in "Suggestable type", with: @ai_suggestion.suggestable_type
    fill_in "Suggestion type", with: @ai_suggestion.suggestion_type
    fill_in "Total token count", with: @ai_suggestion.total_token_count
    fill_in "Uuid", with: @ai_suggestion.uuid
    fill_in "Writing style", with: @ai_suggestion.writing_style
    click_on "Create Ai suggestion"

    assert_text "Ai suggestion was successfully created"
    click_on "Back"
  end

  test "should update Ai suggestion" do
    visit ai_suggestion_url(@ai_suggestion)
    click_on "Edit this ai suggestion", match: :first

    fill_in "Ai model", with: @ai_suggestion.ai_model
    fill_in "Created by", with: @ai_suggestion.created_by_id
    fill_in "Input token count", with: @ai_suggestion.input_token_count
    fill_in "Items count", with: @ai_suggestion.items_count
    fill_in "Output token count", with: @ai_suggestion.output_token_count
    fill_in "Parent", with: @ai_suggestion.parent_id
    fill_in "Request prompt", with: @ai_suggestion.request_prompt
    fill_in "Requested at", with: @ai_suggestion.requested_at.to_s
    fill_in "Responded at", with: @ai_suggestion.responded_at.to_s
    fill_in "Response content", with: @ai_suggestion.response_content
    fill_in "Response content json", with: @ai_suggestion.response_content_json
    fill_in "Response time seconds", with: @ai_suggestion.response_time_seconds
    fill_in "Slug", with: @ai_suggestion.slug
    fill_in "Suggestable attribute", with: @ai_suggestion.suggestable_attribute
    fill_in "Suggestable", with: @ai_suggestion.suggestable_id
    fill_in "Suggestable type", with: @ai_suggestion.suggestable_type
    fill_in "Suggestion type", with: @ai_suggestion.suggestion_type
    fill_in "Total token count", with: @ai_suggestion.total_token_count
    fill_in "Uuid", with: @ai_suggestion.uuid
    fill_in "Writing style", with: @ai_suggestion.writing_style
    click_on "Update Ai suggestion"

    assert_text "Ai suggestion was successfully updated"
    click_on "Back"
  end

  test "should destroy Ai suggestion" do
    visit ai_suggestion_url(@ai_suggestion)
    click_on "Destroy this ai suggestion", match: :first

    assert_text "Ai suggestion was successfully destroyed"
  end
end
