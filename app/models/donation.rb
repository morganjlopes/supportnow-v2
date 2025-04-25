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
  belongs_to :payment_method,  optional: true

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
  validates :charged_in_cents,       numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  before_validation :_ensure_currency_code
  before_validation :_set_user
  before_validation :_convert_dollars_to_cents
  before_save       :_calculate_totals
  before_save       :_ensure_stripe_tokens
  # before_save       :_ensure_comment

  def stripe_customer_id
    user.stripe_customer_id
  end

  def anticipated_roundup_percentage_as_decimal
    percentage = donatable&.base_roundup_percentage || Setting.default_roundup_percentage

    percentage / 100.0
  end

  def processor_payment_intent_secret
    payment_intent_processor_json['client_secret'] if payment_intent_processor_json.present?
  end

  def processor_payment_setup_secret
    payment_method.payment_setup_processor_json['client_secret'] if payment_method.present? && payment_method.payment_setup_processor_json.present?
  end

  def create_stripe_payment_intent!
    return unless processor == "stripe" && payment_intent_processor_id.nil?

    intent = Stripe::PaymentIntent.create(
      customer:           stripe_customer_id,
      amount:             charged_in_cents,
      currency:           currency_code,
      setup_future_usage: "off_session"
    )

    update(
      payment_intent_processor_id: intent.id,
      payment_intent_processor_json: intent,
    )
  end

  def create_stripe_setup_intent!
    return if payment_method.present?

    setup_intent = Stripe::SetupIntent.create(
      customer: stripe_customer_id
    )

    new_payment_method = PaymentMethod.create(
      processor:                    "stripe",
      payment_type:                 "card",
      processor_customer_id:        stripe_customer_id,
      created_by:                   user,
      user:                         user,
      payment_setup_processor_id:   setup_intent.id,
      payment_setup_processor_json: setup_intent,
    )
    
    update(
      payment_method: new_payment_method,
    )
  end

  def store_stripe_charge!
    return unless processor == "stripe" && payment_intent_processor_id.present?

    intent = Stripe::PaymentIntent.retrieve(payment_intent_processor_id)

    update(
      charge_processor_id:             intent.latest_charge,
      charged_processor_response_json: intent,
    )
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
    self.roundup_in_cents                = anticipated_roundup_percentage_as_decimal * intended_gift_in_cents
    self.charged_in_cents                = intended_gift_in_cents + roundup_in_cents
    self.public_processing_fees_in_cents = intended_gift_in_cents * Setting.default_processing_fee_percentage
    self.actual_gift_in_cents            = has_roundup ? intended_gift_in_cents : (intended_gift_in_cents - public_processing_fees_in_cents)
  end

  def _ensure_currency_code
    self.currency_code = donatable.currency_code ||= Setting.default_currency_code if donatable.present? && currency_code.blank?
  end

  def _ensure_stripe_tokens
    create_stripe_payment_intent!
    create_stripe_setup_intent!
  end

  def _ensure_comment
    if comment.blank? && user_comment.present?
      self.comment = Message.create(
        content:     user_comment,
        user:        user,
        messageable: self,
      )
    end
  end
end
