class Campaign < ApplicationRecord
  include Visibility
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :workspace,                                 optional: true
  belongs_to :archived_by,       class_name: 'User',     optional: true
  belongs_to :parent,            class_name: 'Campaign', optional: true
  belongs_to :duplicate_of,      class_name: 'Campaign', optional: true
  belongs_to :template_campaign, class_name: 'Campaign', optional: true
  belongs_to :created_by,        class_name: 'User'
  
  has_many :templated_campaigns,  class_name: 'Campaign', foreign_key: :template_campaign_id
  has_many :donations,            as: :donatable,      dependent: :destroy
  has_many :context_locations,    as: :context,        dependent: :destroy
  has_many :context_capabilities, as: :context,        dependent: :destroy
  has_many :context_topics,       as: :context,        dependent: :destroy
  has_many :user_participations,  as: :participatable, dependent: :destroy
  has_many :pathway_runs,         as: :pathable,       dependent: :destroy
  has_many :reactions,            as: :reactable,      dependent: :destroy
  has_many :ai_suggestions,       as: :suggestable,    dependent: :destroy
  has_many :task_offers,          as: :offerable,      dependent: :destroy
  has_many :task_lists,           as: :listable,       dependent: :destroy
  has_many :reminders,            as: :remindable,     dependent: :destroy
  has_many :distributions,        as: :donatable,      dependent: :destroy
  has_many :locations,            through: :context_locations
  has_many :capabilities,         through: :context_capabilities
  has_many :topics,               through: :context_topics
  has_many :users,                through: :user_participations
  has_many :sections, -> { order(:position) }, class_name: 'CampaignSection', dependent: :destroy
  has_many :tasks,    -> { joins(:task_type).order('task_types.position ASC') }, through: :task_lists

  accepts_nested_attributes_for :subordinates, allow_destroy: true

  has_rich_text    :description
  has_one_attached :featured_image

  scope :templates, -> { where(workspace: nil) }
  scope :templated, -> { where.not(template_campaign_id: nil) }

  enum :status, {
    draft:     0,
    scheduled: 1,
    active:    2,
    completed: 3,
    archived:  4
  }
  
  enum :base_donation_schedule_fee_type, {
    percentage: 0,
    fixed:      1
  }

  attr_accessor :skip_workspace

  validates :name,                                  presence: true, uniqueness: { scope: :workspace_id }
  validates :base_donation_schedule_fee_percentage, presence: true, if: -> { base_donation_schedule_fee_type == 'percentage' }
  validates :base_donation_schedule_fee_in_dollars, presence: true, if: -> { base_donation_schedule_fee_type == 'fixed' }

  after_initialize  :_set_defaults
  before_validation :_ensure_workspace
  before_save       :_ensure_sections
  before_save       :_ensure_description

  def public_tasks
    public_ids = tasks.ids + workspace.tasks.ids

    Task.where(id: public_ids)
  end

  def is_template?
    workspace.nil?
  end

  def from_template?
    template_campaign_id.present?
  end

  def static_suggestions(attr)
    return [] if attr.blank?

    if attr == 'name'
      [
        "A New Wheelchair",
        "An Accessible Van",
        "Relief from Medical Bills",
        "Funeral Expenses",
        "Rent After the Fire",
        "A Wheelchair Ramp",
        "NICU Costs",
        "Post-Surgery Recovery",
        "Dental Care",
        "Medical Travel Costs",
        "A Hospital Bed",
        "Groceries During Treatment",
        "Adoption Legal Fees",
        "Childcare During Recovery",
        "Home Repairs After the Storm",
        "Emergency Room Bills",
        "A Mobility Scooter",
        "School Continuation During Treatment",
        "Lost Wages After an Accident",
        "Emergency Pet Surgery"
      ]
    end
  end

  def self.filter_options
    {
      'All'            => nil,
      'Templates'      => 'templates',
      'By Status'      => Campaign.statuses,
    }
  end

  private

  def _ensure_workspace
    return if skip_workspace || workspace.present?

    self.workspace = Workspace.create(
      name:       name,
      created_by: created_by,
    )
  end

  def _set_defaults
    self.status                                ||= :draft
    self.visibility                            ||= :public
    self.default_locale                        ||= Setting.default_locale
    self.default_timezone                      ||= Setting.default_timezone
    self.currency_code                         ||= Setting.default_currency_code
    self.base_donation_schedule_fee_type       ||= Setting.default_donation_schedule_fee_type
    self.base_donation_schedule_fee_percentage ||= Setting.default_donation_schedule_fee_percentage
    self.base_donation_schedule_fee_in_dollars ||= Setting.default_donation_schedule_fee_in_dollars
    self.default_donation_amount_in_dollars    ||= Setting.default_donation_amount_in_dollars
    self.base_processing_fee_percentage        ||= Setting.default_processing_fee_percentage
    self.base_roundup_percentage               ||= Setting.default_roundup_percentage
  end

  def _ensure_sections
    return if sections.any?
    
    section_array = [
      {
        section_type:  :featured_image,
        section_size:  :large,
        position:      1,
        created_by_id: created_by.id
      },
      {
        section_type: :description,
        section_size: :large,
        position:     2,
        created_by_id: created_by.id
      },
      {
        section_type: :beneficiary,
        section_size: :large,
        position:     3,
        created_by_id: created_by.id
      },
      {
        name:          "Donate",
        section_type:  :donations,
        section_size:  :large,
        is_pinned:     true,
        position:      4,
        created_by_id: created_by.id
      },
      {
        section_type: :gift_cards,
        section_size: :large,
        position:      5,
        created_by_id: created_by.id
      },
      {
        section_type: :share,
        section_size: :large,
        position:      6,
        created_by_id: created_by.id
      },
      {
        section_type: :subordinates,
        section_size: :large,
        position:      7,
        created_by_id: created_by.id
      },
      {
        name:         "Bring a Meal",
        is_pinned:     true,
        section_type: :volunteer,
        section_size: :large,
        position:      8,
        created_by_id: created_by.id,
        scopes:       ['meals']
      },
      {
        name:         "Lend a Hand",
        section_type: :volunteer,
        is_pinned:     true,
        section_size: :large,
        position:      9,
        created_by_id: created_by.id
      },
      {
        name:          "Stay Updated",
        section_type:  :updates,
        section_size:  :large,
        is_pinned:     true,
        position:      10,
        created_by_id: created_by.id
      },
      {
        section_type: :in_honor,
        section_size: :large,
        position:      11,
        created_by_id: created_by.id
      },
      # {
      #   name:          "Events",
      #   section_type:  :events,
      #   section_size:  :large,
      #   position:      11,
      #   created_by_id: created_by.id
      # },
      {
        section_type: :comments,
        section_size: :large,
        position:      12,
        created_by_id: created_by.id
      },
    ]

    sections.new(section_array)
  end

  def _ensure_description
    return if description.present?

    self.description = Setting.default_campaign_description
  end
end
