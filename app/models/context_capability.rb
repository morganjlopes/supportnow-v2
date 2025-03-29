class ContextCapability < ApplicationRecord
  belongs_to :context, polymorphic: true
  belongs_to :capability
end
