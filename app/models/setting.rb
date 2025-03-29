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
  field :default_processing_fee_percentage,        type: :decimal, default: 2.7
  field :default_roundup_percentage,               type: :decimal, default: 12.0

  def self.default_message_user
    begin 
      User.find(default_message_user_id)
    rescue ActiveRecord::RecordNotFound
      nil
    end
  end
end
