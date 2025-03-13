class User < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable, :trackable, :lockable

  belongs_to :mailing_address, class_name: "Address", optional: true

  has_many :social_profiles, as: :profilable, dependent: :destroy

  accepts_nested_attributes_for :mailing_address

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
