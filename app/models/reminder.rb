class Reminder < ApplicationRecord
  include ScheduledFrom
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :remindable, polymorphic: true
  belongs_to :user

  has_rich_text :description

  validates :name, presence: true
end
