class ContextTopic < ApplicationRecord
  belongs_to :context, polymorphic: true
  belongs_to :topic
end
