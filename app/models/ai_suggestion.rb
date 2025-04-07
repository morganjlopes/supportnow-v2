class AiSuggestion < ApplicationRecord
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  belongs_to :suggestable, polymorphic: true
  belongs_to :parent,      optional: true
  belongs_to :created_by,  optional: true

  enum :ai_model, {
    gemini: 0,
  }

  scope :processed, -> { where.not(responded_at: nil) }

  before_save :_async_with_model

  def clear_response!
    update(
      response_content:      nil,
      response_content_json: nil,
      responded_at:          nil,
    )
  end

  def fetch_gemini_response!
    response = GeminiApi.new.call(request_prompt)

    text_part = response.dig("candidates", 0, "content", "parts", 0, "text")
    
    # Extract JSON from markdown-style code block
    json_match = text_part.match(/```json\n(.*)\n```/m)
    json_text = json_match ? json_match[1] : text_part
    
    update(
      response_content:      text_part,
      response_content_json: JSON.parse(json_text),
      responded_at:          Time.now,
    )
  end

  def initialize_alternatives(model, attribute, items_count = 3)
    base_prompt = "Generate #{items_count} alternatives for the #{attribute} of this #{model}: #{suggestable.attributes}"
    base_prompt += "Example Response: [\"Suggestion 1\", \"Suggestion 2\", \"Suggestion 3\"]"
    
    self.ai_model              = model
    self.suggestable_attribute = attribute
    self.items_count           = items_count
    self.request_prompt        = base_prompt
    self.suggestion_type       = 'alternatives'
    self.writing_style         = 'clear, concise, and compelling'
  end

  private

  def _async_with_model
    return if responded_at.present?

    fetch_gemini_response!
  end

end
