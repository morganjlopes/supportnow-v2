class SocialProfile < ApplicationRecord
  include PgSearch::Model

  audited
  
  belongs_to :profilable, polymorphic: true, optional: true

  enum :brand, {
    facebook:  0,
    twitter:   1,
    instagram: 2,
    linkedin:  3,
    tiktok:    4,
    youtube:   5,
    pinterest: 6,
    twitch:    7,
    discord:   8,
    reddit:    9,
    whatsapp:  10,
    medium:    11,
  }

  scope :contains, -> (q) { where("url iLIKE ?", "%#{q}%") }

  pg_search_scope :contains, 
                  against: [
                    :url,
                    :username
                  ],
                  using: {
                    tsearch: { prefix: true }
                  }

  validates :brand, presence: true
  validates :url, presence: true, format: { with: VALID_URL_REGEX, message: 'is not a valid URL' }

  before_save :_extract_username

  def name
    (brand + ": " + profilable.name).titleize
  end

  def self.filter_options
    {
      'All' => nil,
      'By Brand' => self.brands
    }
  end

  private

  def _extract_username
    return if url.blank? || username.present?

    case brand.to_sym
    when :facebook
      match = url.match(/facebook\.com\/(?:profile\.php\?id=)?([^\/?&]+)/i)
    when :twitter
      match = url.match(/twitter\.com\/([^\/?&]+)/i)
    when :instagram
      match = url.match(/instagram\.com\/([^\/?&]+)/i)
    when :linkedin
      match = url.match(/linkedin\.com\/in\/([^\/?&]+)/i)
    when :tiktok
      match = url.match(/tiktok\.com\/@([^\/?&]+)/i)
    when :youtube
      match = url.match(/youtube\.com\/(?:user|channel)\/([^\/?&]+)/i)
    when :pinterest
      match = url.match(/pinterest\.com\/([^\/?&]+)/i)
    when :twitch
      match = url.match(/twitch\.tv\/([^\/?&]+)/i)
    when :discord
      match = url.match(/discord\.gg\/([^\/?&]+)/i)
    when :reddit
      match = url.match(/reddit\.com\/user\/([^\/?&]+)/i)
    when :whatsapp
      match = url.match(/wa\.me\/([^\/?&]+)/i)
    when :medium
      match = url.match(/medium\.com\/@([^\/?&]+)/i)
    else
      match = nil
    end

    self.username = match[1] if match
  end
end
