class Merchant < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :user
  belongs_to :created_by

  has_many :gift_cards, dependent: :destroy

  enum :provider, [
    :gyft,
  ]

  scope :active,   -> { where(status: :active) }
  scope :inactive, -> { where(status: :inactive) }

  def self.filter_options
    {
      'All' => nil,
      'Active' => 'active',
      'Inactive' => 'inactive',
    }
  end
end
