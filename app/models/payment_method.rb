class PaymentMethod < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :user
  belongs_to :created_by, class_name: 'User', optional: true

  has_many :donations

  enum :processor, [
    :stripe,
  ]
  
  enum :payment_type, [
    :card,
    :ach
  ]

  scope :active, -> { where(is_active: true) }
  scope :inactive, -> { where(is_active: false) }

  def self.filter_options
    {
      'All' => nil,
      'Recent' => 'recent',
      'Active' => 'active',
    }
  end
end
