class Post < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  include Visibility
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :postable, polymorphic: true, optional: true

  has_many :context_topics, as: :context,   dependent: :destroy
  has_many :reactions,      as: :reactable, dependent: :destroy
  has_many :topics,         through: :context_topics
  has_many :ai_suggestions, -> { order(created_at: :desc) }, as: :suggestable, dependent: :destroy

  has_rich_text :content

  enum :post_type, {
    default: 0,
    page:    1,
    faq:     2,
    product: 3,
    grant:   4,
    event:   5,
    update:  6,
  }, prefix: true

  attr_accessor :tags_array

  default_scope { order(is_pinned: :desc, published_at: :desc) }

  pg_search_scope :contains, 
                  against: [
                    :name
                  ],
                  associated_against: {
                    topics: [:name],
                    rich_text_content: [:body]
                  },
                  using: {
                    tsearch: { prefix: true }
                  }

  scope :published, -> { where('published_at <= ?', Time.now) }
  scope :pinned, -> { where(is_pinned: true) }

  validates :name, presence: true, uniqueness: { scope: :parent_id }
  validates :post_type, presence: true

  before_save :_parse_tags_array
  before_save :_ensure_ai_suggestions

  def self.publishable_options
    {
      "ASAP"      => Time.now,
      "In 1 hour" => Time.now + 1.hour,
      "In 1 day"  => Time.now + 1.day,
      "In 1 week" => Time.now + 1.week,
      "Custom"    => nil
    }
  end

  def self.filter_options
    {
      'All'            => nil,
      'Recent'         => 'recent',
      'Published'      => 'published',
      'Pinned'         => 'pinned',
      'Public'         => 'visibility_public',
      'Private'        => 'visibility_private',
      'Hidden'         => 'visibility_hidden',
      'By Post Types'  => Post.post_types
    }
  end

  def attribute_suggestions(attr)
    ai_suggestions.processed.where(suggestable_attribute: attr).pluck(:response_content_json).flatten
  end

  private

  def _parse_tags_array
    tags_touched = self.tags_array.present? || self.tags_array != nil

    self.tags = self.tags_array.split(',') if tags_touched
  end

  def _ensure_ai_suggestions
    ai_suggestions.new.initialize_alternatives('gemini', 'name', 3)    if self.name_changed? || self.ai_suggestions.empty?
    ai_suggestions.new.initialize_alternatives('gemini', 'content', 3) if self.ai_suggestions.empty?
  end

end
