class Chat < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :sluggable

  audited

  belongs_to :chattable, polymorphic: true, optional: true

  enum :visibility, {
    public:  0,
    private: 1,
    hidden:  2,
  }, prefix: true

  pg_search_scope :contains, 
                  against: [
                    :name,
                  ],
                  using: {
                    tsearch: { prefix: true }
                  }

  validates :name, presence: true

  def sluggable
    SecureRandom.hex(8)
  end
end
