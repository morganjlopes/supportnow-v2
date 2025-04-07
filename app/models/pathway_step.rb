class PathwayStep < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid
  
  default_scope { order(:position) }
  acts_as_list scope: :pathway
  audited

  belongs_to :pathway, optional: true

  has_many :pathway_step_progresses, dependent: :destroy

  validates :name, presence: true

  def self.partial_options
    [
      "general/name",
      "general/description",
      "general/featured_image",
      "general/locations",
      "workspace/locations",
      "workspace/topics",
      "campaign/name",
    ]
  end
end
