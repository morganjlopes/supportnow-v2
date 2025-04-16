class PaymentMethod < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :user
  belongs_to :created_by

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
