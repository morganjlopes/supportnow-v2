class EntityTopic < ApplicationRecord
  belongs_to :entity
  belongs_to :topic
end
