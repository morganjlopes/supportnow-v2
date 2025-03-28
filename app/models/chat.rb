class Chat < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :sluggable

  audited

  belongs_to :chattable, polymorphic: true, optional: true

  has_many :messages, as: :messageable, dependent: :destroy
  has_many :reactions, through: :messages

  accepts_nested_attributes_for :messages
  
  attr_accessor :first_message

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

  before_save :_ensure_first_message

  def sluggable
    SecureRandom.hex(8)
  end

  def self.filter_options
    {
      'All'            => nil,
      'Recent'         => 'recent',
      'Public'         => 'visibility_public',
      'Private'        => 'visibility_private',
      'Hidden'         => 'visibility_hidden',
    }
  end

  private

  def _ensure_first_message
    return unless first_message.present?
    
    messages.build(
      content: first_message,
      user:    User.first,
    )
  end
end
