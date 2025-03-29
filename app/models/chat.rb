class Chat < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :sluggable

  audited

  belongs_to :chattable, polymorphic: true, optional: true
  belongs_to :created_by, class_name: 'User', optional: true

  has_many :messages, as: :messageable, dependent: :destroy
  has_many :reactions, through: :messages
  has_many :user_participations, as: :participatable, dependent: :destroy
  has_many :users, through: :user_participations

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
  
  before_validation :_ensure_minimum_users
  before_validation :_ensure_first_users
  before_validation :_ensure_unique_users
  before_validation :_ensure_name
  before_save       :_ensure_first_message

  def sluggable
    SecureRandom.hex(8)
  end

  def potential_users(current_user = nil)
    included_user_ids = User.all.ids
    included_user_ids -= [current_user.id] if current_user.present?

    User.where(id: included_user_ids)
  end

  def can_add_users?
    chattable_type != 'User'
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
    return unless first_message.present? && Setting.default_message_user.present?
    
    messages.build(
      content: first_message,
      user: Setting.default_message_user,
    )
  end

  def _ensure_first_users
    users << chattable  if chattable_type == 'User'
    if created_by.present?
      self.user_participations.build(
        user: created_by,
        role: :owner
      )
    end
  end

  def _ensure_minimum_users
    if users.size < 1 && chattable_type != 'User'
      errors.add(:users, 'must have at least 1 other person in a chat')
    end
  end

  def _ensure_unique_users
    # WIP ensure you can't create a chat with the exact same users
  end

  def _ensure_name
    self.name = users.map(&:name).uniq.sort.to_sentence if name.blank?
  end
end
