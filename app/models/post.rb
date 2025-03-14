class Post < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :postable, polymorphic: true, optional: true

  has_many :post_topics, dependent: :destroy
  has_many :topics, through: :post_topics
  has_many :reactions, as: :reactable, dependent: :destroy

  has_rich_text :content

  enum :post_type, {
    default: 0,
    page:    1,
    faq:     2,
    product: 3,
  }

  enum :visibility, {
    public:  0,
    private: 1,
    hidden:  2,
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

  private

  def _parse_tags_array
    tags_touched = self.tags_array.present? || self.tags_array != nil

    self.tags = self.tags_array.split(',') if tags_touched
  end

end
