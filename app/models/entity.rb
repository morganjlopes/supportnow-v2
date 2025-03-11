class Entity < ApplicationRecord
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  has_rich_text :description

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
