class GiftCard < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :beneficiary, class_name: "User", optional: true
  belongs_to :claimed_by,  class_name: "User", optional: true
  belongs_to :created_by,  class_name: "User"
  belongs_to :donation
  belongs_to :donatable,   polymorphic: true
  belongs_to :merchant,    optional: true
  belongs_to :task_type,   optional: true

  attr_accessor :opening_balance_in_dollars

  before_validation :_convert_dollars_to_cents

  private

  def _convert_dollars_to_cents
    self.opening_balance_in_cents = (opening_balance_in_dollars.to_f * 100).round if opening_balance_in_dollars.present?
  end
end
