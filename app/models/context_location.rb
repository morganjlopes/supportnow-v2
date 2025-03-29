class ContextLocation < ApplicationRecord
  belongs_to :context, polymorphic: true
  belongs_to :location
end
