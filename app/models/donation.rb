class Donation < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :user
  belongs_to :taskable,        optional: true, polymorphic: true
  belongs_to :donatable,                       polymorphic: true
  belongs_to :distribution,    optional: true
  belongs_to :source_schedule, optional: true
  belongs_to :comment,         optional: true
  belongs_to :refunded_by,     optional: true
  belongs_to :dedicated_to,    optional: true

  attr_accessor :intended_gift_in_dollars

  enum :processor, {
    stripe: 0,
  }

  scope :refunded, -> { where.not(refunded_at: nil) }
  scope :active,   -> { where(refunded_at: nil) }
  scope :charged,  -> { where.not(charged_at: nil) }

  validates :intended_gift_in_cents, numericality: { greater_than_or_equal_to: 0 }, presence: true
end
