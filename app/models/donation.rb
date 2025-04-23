class Donation < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :user
  belongs_to :donatable,                       polymorphic: true
  belongs_to :taskable,        optional: true, polymorphic: true
  belongs_to :distribution,    optional: true
  belongs_to :source_schedule, optional: true
  belongs_to :comment,         optional: true, class_name: "Message"
  belongs_to :refunded_by,     optional: true
  belongs_to :dedicated_to,    optional: true

  store_accessor :user_details_json, :user_first_name, :user_last_name, :user_email, :user_comment

  attr_accessor :intended_gift_in_dollars

  accepts_nested_attributes_for :comment, allow_destroy: true

  enum :processor, {
    stripe: 0,
  }

  scope :refunded, -> { where.not(refunded_at: nil) }
  scope :active,   -> { where(refunded_at: nil) }
  scope :charged,  -> { where.not(charged_at: nil) }

  validates :intended_gift_in_cents, numericality: { greater_than_or_equal_to: 0 }, presence: true

  before_validation :_set_user
  before_validation :_convert_dollars_to_cents
  before_save       :_calculate_totals

  def anticipated_roundup_percentage_as_decimal
    percentage = donatable&.base_roundup_percentage || Setting.default_roundup_percentage

    percentage / 100.0
  end

  private

  def _set_user
    if user_id.nil? && user_details_json.present?
      self.user = User.find_or_create_by(email: user_email) do |user|
        user.first_name = user_first_name
        user.last_name  = user_last_name
        user.password   = SecureRandom.hex(10)
      end
    end
  end

  def _convert_dollars_to_cents
    self.intended_gift_in_cents = convert_dollars_to_cents(intended_gift_in_dollars) if intended_gift_in_dollars.present?
  end

  def _calculate_totals
    self.roundup_in_cents = anticipated_roundup_percentage_as_decimal * intended_gift_in_cents
    self.charged_in_cents = intended_gift_in_cents + roundup_in_cents
  end
end
