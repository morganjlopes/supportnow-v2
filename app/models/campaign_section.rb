class CampaignSection < ApplicationRecord
  include Visibility
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  default_scope { order(:position) }
  acts_as_list scope: :campaign

  belongs_to :campaign
  belongs_to :created_by, optional: true

  scope :pinned, -> { where(is_pinned: true) }

  enum :section_type, {
    featured_image: 0,
    description:    1,
    beneficiary:    2,
    donations:      3,
    gift_cards:     4,
    share:          5,
    updates:        6,
    comments:       7,
    in_honor:       8,
    volunteer:      9,
    subordinates:   10,
    events:         11,
  }

  enum :section_size, {
    small: 0,
    medium: 1,
    large: 2,
  }
end
