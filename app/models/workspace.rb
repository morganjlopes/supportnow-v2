class Workspace < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited
  visitable :ahoy_visit

  belongs_to :created_by,   class_name: 'User',      optional: true
  belongs_to :beneficiary,  class_name: 'User',      optional: true
  belongs_to :archived_by,  class_name: 'User',      optional: true
  belongs_to :duplicate_of, class_name: 'Workspace', optional: true

  has_many :context_locations,    as: :context,    dependent: :destroy
  has_many :context_capabilities, as: :context,    dependent: :destroy
  has_many :context_topics,       as: :context,    dependent: :destroy
  has_many :task_lists,           as: :listable,   dependent: :destroy
  has_many :reminders,            as: :remindable, dependent: :destroy
  has_many :distributions,        as: :donatable,  dependent: :destroy
  has_many :locations,            through: :context_locations
  has_many :capabilities,         through: :context_capabilities
  has_many :topics,               through: :context_topics
  has_many :tasks,                through: :task_lists
  has_many :campaigns
  has_many :groups
  has_many :donations, through: :campaigns
  has_many :updates, -> { where(post_type: :update) }, class_name: "Post", as: :postable
  has_many :events,  -> { where(post_type: :event) },  class_name: "Post", as: :postable
  has_many :grants,  -> { where(post_type: :grant) },  class_name: "Post", as: :postable


  has_rich_text :description

  validates :name, presence: true, uniqueness: true

  before_save :_ensure_template_groups
  before_save :_ensure_task_lists

  def users
    user_ids = UserParticipation.where(participatable: campaigns).pluck(&:user_ids)
    User.where(id: user_ids)
  end

  def all_task_lists
    all_ids = TaskList.where(listable: self).or(TaskList.where(listable: campaigns)).ids
    TaskList.where(id: all_ids)
  end

  def all_tasks
    all_ids = Task.where(taskable: self).or(Task.where(taskable: campaigns)).ids
    Task.where(id: all_ids)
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

  def _ensure_task_lists
    return unless task_lists.count == 0

    task_lists.new(name: 'Public Tasks', description: 'A default place to add tasks for public support.')
    task_lists.new(name: 'Private Tasks', description: 'A place to add internal tasks, to keep them seperate from public tasks.')
  end

end
