class Group < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  default_scope { order(:position) }
  acts_as_list scope: :workspace
  audited

  belongs_to :created_by, optional: true
  belongs_to :workspace, optional: true

  has_many :user_participations, as: :participatable, dependent: :destroy
  has_many :users,               through: :user_participations

  enum :group_type, {
    default: 0,
    custom:  1
  }

  scope :templates, -> { where(workspace_id: nil) }

  validates :name, presence: true

  before_update :_reset_group_type

  def self.filter_options
    {
      'All'            => nil,
      'Templates'      => 'templates',
    }
  end

  private

  def _reset_group_type
    self.group_type = 'custom' if name_changed?
  end
end
