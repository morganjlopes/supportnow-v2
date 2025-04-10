class Message < ApplicationRecord
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :messageable, polymorphic: true
  belongs_to :user

  has_rich_text :content
  
  has_many :reactions, as: :reactable,  dependent: :destroy
  has_many :reminders, as: :remindable, dependent: :destroy

  enum :status, {
    draft:      0,
    sent:       1,
    delivered:  2,
  }, prefix: true

  validates :content, presence: true

  before_save :_strip_content

  def name
    content.to_plain_text.truncate(50)
  end

  def from_user?(specific_user)
    user == specific_user
  end

  def self.filter_options
    {
      'All'         => nil,
      'Recent'      => 'recent',
      'Draft'       => 'status_draft',
      'Sent'        => 'status_sent',
      'Delivered'   => 'status_delivered',
    }
  end

  private

  def _strip_content
    # stripe whitespace from the content without losing html
    self.content = content.to_s.strip
  end
end
