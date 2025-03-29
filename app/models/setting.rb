# RailsSettings Model
class Setting < RailsSettings::Base
  cache_prefix { "v1" }

  field :host, type: :string, default: ENV['HOST_URL'] || "http://localhost:3000"
  field :site_name, type: :string, default: "SupportNow"
  field :default_message_user_id, type: :integer, default: 1
  field :default_message_content, type: :text, default: "Welcome to SupportNow! We're on a mission to help families during major life events. Thanks for joining us!"
  # field :default_locale, default: "en", type: :string
  # field :confirmable_enable, default: "0", type: :boolean
  # field :admin_emails, default: "admin@rubyonrails.org", type: :array
  # field :omniauth_google_client_id, default: (ENV["OMNIAUTH_GOOGLE_CLIENT_ID"] || ""), type: :string, readonly: true
  # field :omniauth_google_client_secret, default: (ENV["OMNIAUTH_GOOGLE_CLIENT_SECRET"] || ""), type: :string, readonly: true

  def self.default_message_user
    begin 
      User.find(default_message_user_id)
    rescue ActiveRecord::RecordNotFound
      nil
    end
  end
end
