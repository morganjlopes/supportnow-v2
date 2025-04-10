class Workspace < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited
  visitable :ahoy_visit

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
  has_many :groups
  has_many :task_lists, as: :listable, dependent: :destroy
  has_many :tasks, through: :task_lists
  has_many :reminders, as: :remindable, dependent: :destroy

  has_rich_text :description

  validates :name, presence: true, uniqueness: true

  before_save :_ensure_template_groups

  def users
    UserParticipation.where(participatable: campaigns).map(&:user)
  end

  def self.filter_options
    {
      "All" => nil,
      "Recent" => "recent",
    }
  end

  private

  def _ensure_template_groups
    if Group.templates.count > 0 && groups.count == 0
      Group.templates.each do |template|
        groups.new(name: template.name, description: template.description)
      end
    end
  end

end
