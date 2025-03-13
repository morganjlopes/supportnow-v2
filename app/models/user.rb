class User < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable, :lockable

  has_many :social_profiles, as: :profilable, dependent: :destroy

  scope :contains, ->(query) { where("first_name ILIKE ? OR last_name ILIKE ? OR email ILIKE ?", "%#{query}%", "%#{query}%", "%#{query}%") }

  def name
    "#{first_name} #{last_name}"
  end

  def self.filter_options
    {
      "All" => nil,
      "Recent" => "recent",
    }
  end
end
