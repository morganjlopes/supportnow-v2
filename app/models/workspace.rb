class Workspace < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :created_by, class_name: 'User', optional: true
  belongs_to :beneficiary, class_name: 'User', optional: true
  belongs_to :archived_by, class_name: 'User', optional: true
  belongs_to :duplicate_of, class_name: 'Workspace', optional: true

  has_many :context_locations,    as: :context, dependent: :destroy
  has_many :context_capabilities, as: :context, dependent: :destroy
  has_many :context_topics,       as: :context, dependent: :destroy
  has_many :locations,    through: :context_locations
  has_many :capabilities, through: :context_capabilities
  has_many :topics,       through: :context_topics
  has_many :campaigns

  has_rich_text :description

  validates :name, presence: true, uniqueness: true
end
