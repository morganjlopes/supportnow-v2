class Pathway < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  validates :name, presence: true, uniqueness: true

  def self.pathable_type_options
    [
      "Campaign",
    ]
  end
end
