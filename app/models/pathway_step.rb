class PathwayStep < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid
  
  default_scope { order(:position) }
  acts_as_list scope: :pathway
  audited

  belongs_to :pathway, optional: true

  validates :name, presence: true

  def self.partial_options
    [
      "general/name",
      "general/description",
      "general/photo",
      "general/locations",
    ]
  end
end
