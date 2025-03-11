class Entity < ApplicationRecord
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  has_many :social_profiles, as: :profilable, dependent: :destroy
  has_many :entity_locations, dependent: :destroy
  has_many :locations, through: :entity_locations

  has_rich_text :description

  accepts_nested_attributes_for :social_profiles, allow_destroy: true

  default_scope { order(:name) }

  scope :with_website_url, -> { where.not(website_url: nil) }

  validates :name, presence: true, uniqueness: { scope: :parent_id }

  def self.filter_options
    {
      'Recent' => 'recent',
      'With Website' => 'with_website_url'
    }
  end
end
