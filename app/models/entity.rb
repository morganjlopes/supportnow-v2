class Entity < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited
  
  has_many :context_locations,    as: :context,    dependent: :destroy
  has_many :context_capabilities, as: :context,    dependent: :destroy
  has_many :context_topics,       as: :context,    dependent: :destroy
  has_many :social_profiles,      as: :profilable, dependent: :destroy
  has_many :locations,            through: :context_locations
  has_many :capabilities,         through: :context_capabilities
  has_many :topics,               through: :context_topics

  has_rich_text :description

  accepts_nested_attributes_for :social_profiles, allow_destroy: true

  default_scope { order(:name) }

  pg_search_scope :contains, 
                  against: [
                    :name,
                    :website_url
                  ],
                  associated_against: {
                    social_profiles: [:username],
                    rich_text_description: [:body]
                  },
                  using: {
                    tsearch: { prefix: true }
                  }

  scope :with_website_url,     -> { where.not(website_url: nil) }
  scope :with_locations,       -> { joins(:locations).distinct }
  scope :with_topics,          -> { joins(:topics).distinct }
  scope :with_social_profiles, -> { joins(:social_profiles).distinct }

  validates :name, presence: true, uniqueness: { scope: :parent_id }

  def self.filter_options
    {
      'All' => nil,
      'Recent' => 'recent',
      'With Website' => 'with_website_url',
      'With Locations' => 'with_locations',
      'With Topics' => 'with_topics',
      'With Socials' => 'with_social_profiles'
    }
  end
end
