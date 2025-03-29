class Workspace < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :created_by, class_name: 'User', optional: true
  belongs_to :beneficiary, class_name: 'User', optional: true
  belongs_to :archived_by, class_name: 'User', optional: true
  belongs_to :duplicate_of, class_name: 'Workspace', optional: true

  has_rich_text :description

  validates :name, presence: true, uniqueness: true
end
