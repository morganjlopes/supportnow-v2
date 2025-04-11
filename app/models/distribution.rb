class Distribution < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :donatable,              polymorphic: true
  belongs_to :created_by,             class_name: "User", optional: true
  belongs_to :transfer_requested_by,  class_name: "User", optional: true
  belongs_to :transferred_by,         class_name: "User", optional: true
  belongs_to :transferred_to,         class_name: "User", optional: true
  belongs_to :paid_out_by,            class_name: "User", optional: true

  def total_fee_in_cents
    (unsettled_donations_fee_in_cents || 0) +
    (additional_transfer_fee_in_cents || 0)
  end
end
