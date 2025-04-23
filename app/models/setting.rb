# RailsSettings Model
class Setting < RailsSettings::Base
  cache_prefix { "v1" }

  field :host, type: :string, default: ENV['HOST_URL'] || "http://localhost:3000"
  field :site_name, type: :string, default: "SupportNow"
  field :default_message_user_id, type: :integer, default: 1
  field :default_message_content, type: :text, default: "Welcome to SupportNow! We're on a mission to help families during major life events. Thanks for joining us!"

  field :default_locale,             type: :string, default: "en"
  field :default_timezone,           type: :string, default: "UTC"
  field :default_currency_code,      type: :string, default: "USD"
  field :default_currency_symbol,    type: :string, default: "$"
  field :default_currency_delimiter, type: :string, default: ","
  field :default_currency_separator, type: :string, default: "."
  field :default_currency_precision, type: :integer, default: 2

  field :default_donation_schedule_fee_type,       type: :string, default: "percentage"
  field :default_donation_schedule_fee_percentage, type: :decimal, default: 5.0
  field :default_donation_schedule_fee_in_dollars, type: :decimal, default: 5.0
  field :default_donation_amount_in_dollars,       type: :decimal, default: 100.0
  field :default_gift_card_amount_in_dollars,      type: :decimal, default: 150.0
  field :default_processing_fee_percentage,        type: :decimal, default: 2.7
  field :default_roundup_percentage,               type: :decimal, default: 12.0

  field :default_campaign_description,             type: :text, default: [
    "Welcome to our home for support.",
    "We set this up to give clear direction to everyone who wants to help the family.",
    "Whether you're willing to give money, send meals, or lend a hand, your support makes a real difference.",
    "Those who would like to help the family can:",
    "1. Choose from support options.",
    "2. 'Share' to spread the word to family and friends.",
    "3. 'Follow' to updates to stay informed",
    "Thank you.",
  ].map { |x| "<p>#{x}</p>" }.join("\n")

  field :default_donation_comment_options,             type: :text, default: [
    "You’re not alone in this.",
    "Sending you strength for the road ahead.",
    "Thinking of you and your family.",
    "Wishing you peace and resilience.",
    "Hoping this helps in a small way.",
    "Here for you — in spirit and in support.",
    "Wishing you steadier days soon.",
    "With care from afar.",
    "Pulling for you every step of the way.",
    "Just a little light for the path ahead.",
    "You've got more people rooting for you than you know.",
    "Small gift, big heart behind it.",
    "From one human to another — you matter.",
    "No one gets through this stuff alone.",
    "Hope today feels a little more possible.",
    "You’re doing better than you think.",
    "We're standing with you — even from here.",
    "This comes with a lot of hope attached.",
    "One step at a time. You’ve got this.",
    "We all need each other sometimes.",
    "Wishing you moments of calm and clarity.",
    "Rooting for you quietly but consistently.",
    "Take what you need, when you need it.",
    "A little reminder that people care.",
    "Even small support can ripple wide.",
    "May this bring a moment of ease.",
    "Hoping this helps you breathe a bit easier.",
    "You’re seen. You’re supported.",
    "Peace to you and your people.",
    "Whatever this helps cover — we’re glad to help."
  ]

  field :free_monthly_transfers_count,                type: :integer, default: 2
  field :default_transfer_float_fee_percentage,       type: :decimal, default: 3.0
  field :additional_monthly_transfers_fee_percentage, type: :integer, default: 2.0

  def self.default_message_user
    begin 
      User.find(default_message_user_id)
    rescue ActiveRecord::RecordNotFound
      nil
    end
  end
end
