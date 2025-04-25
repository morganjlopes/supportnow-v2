class User < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable, :lockable

  belongs_to :mailing_address, class_name: "Address", optional: true

  has_many :donations
  has_many :task_offers
  has_many :reminders
  has_many :social_profiles,           as: :profilable, dependent: :destroy
  has_many :distributions,             as: :donatable,  dependent: :destroy
  has_many :reactions,                 dependent: :destroy
  has_many :messages,                  dependent: :destroy
  has_many :user_participations,       dependent: :destroy
  has_many :pathway_runs,              dependent: :destroy
  has_many :recurring_schedules,       dependent: :destroy
  has_one  :admin_chat,                class_name: "Chat",         as: :chattable, dependent: :destroy
  has_many :created_chats,             class_name: "Chat",         foreign_key: :created_by_id, dependent: :nullify
  has_many :created_workspaces,        class_name: "Workspace",    foreign_key: :created_by_id, dependent: :nullify
  has_many :created_campaigns,         class_name: "Campaign",     foreign_key: :created_by_id, dependent: :nullify
  has_many :accepted_task_offers,      class_name: "TaskOffer",    foreign_key: :accepted_by_id
  has_many :received_distributions,    class_name: "Distribution", foreign_key: :transferred_to_id
  has_many :created_distributions,     class_name: "Distribution", foreign_key: :created_by_id
  has_many :created_gift_cards,        class_name: "GiftCard",     foreign_key: :created_by_id
  has_many :claimed_gift_cards,        class_name: "GiftCard",     foreign_key: :claimed_by_id
  has_many :transferred_distributions, class_name: "Distribution", foreign_key: :transferred_by_id
  has_many :paid_out_distributions,    class_name: "Distribution", foreign_key: :paid_out_by_id
  has_many :chats,                     through: :user_participations, source: :participatable, source_type: "Chat"

  accepts_nested_attributes_for :mailing_address

  scope :contains, ->(query) { where("first_name ILIKE ? OR last_name ILIKE ? OR email ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%") }

  before_save :_ensure_admin_chat
  before_save :_ensure_stripe_customer_id

  def name
    "#{first_name} #{last_name}"
  end

  def can_edit?(participatable)
    return false if participatable.blank?

    user_participations.where(role: [:manager, :owner], participatable: participatable).exists? ||
    is_admin == true
  end

  def is_member?(participatable)
    user_participations.where(participatable: participatable).exists?
  end

  def emojis_by_reactable(reactable)
    reactions.where(reactable: reactable).pluck(:emoji)
  end

  def self.filter_options
    {
      "All" => nil,
      "Recent" => "recent",
    }
  end

  private
  
  def _ensure_admin_chat
    return if admin_chat.present?
    
    build_admin_chat(
      name:          "SupportNow Team",
      first_message: Setting.default_message_content,
    )
  end

  def _ensure_stripe_customer_id
    return if stripe_customer_id.present?

    stripe_customer = Stripe::Customer.create(
      name:     self.name,
      email:    self.email,
      metadata: {
        uuid: self.uuid,
      }
    )

    self.stripe_customer_id = stripe_customer.id

    rescue Stripe::StripeError => e
      Rails.logger.error("Stripe Error: #{e.message}")
  end
end
