class Task < ApplicationRecord
  include ScheduledFrom
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  audited

  belongs_to :taskable,     optional: true, polymorphic: true
  belongs_to :task_type,    optional: true
  belongs_to :task_list,    optional: true
  belongs_to :created_by,   optional: true, class_name: 'User'
  belongs_to :completed_by, optional: true, class_name: 'User'

  has_many :reactions,           as: :reactable,      dependent: :destroy
  has_many :reminders,           as: :remindable,     dependent: :destroy

  scope :by_task_types, ->(slugs) {
    joins(:task_type).where(task_types: { slug: slugs })
  }
  scope :meals, -> { by_task_types(['meals']) }
  scope :by_date, -> { group_by(&:start_on) }

  enum :priority, {
    low: 0,
    medium: 1,
    high: 2,
    urgent: 3
  }

  has_rich_text :description
  has_rich_text :instructions

  validates :name, presence: true

  def user
    created_by || taskable&.user
  end

  def start_on
    start_at&.to_date
  end

  def self.filter_options
    {
      "All" => nil,
      "Recent" => "recent",
    }
  end
end
