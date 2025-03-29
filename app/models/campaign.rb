class Campaign < ApplicationRecord
  include Visibility
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :workspace,                            optional: true
  belongs_to :archived_by,  class_name: 'User',     optional: true
  belongs_to :parent,       class_name: 'Campaign', optional: true
  belongs_to :duplicate_of, class_name: 'Campaign', optional: true
  belongs_to :created_by,   class_name: 'User'

  has_many :context_locations,    as: :context, dependent: :destroy
  has_many :context_capabilities, as: :context, dependent: :destroy
  has_many :context_topics,       as: :context, dependent: :destroy
  has_many :locations,    through: :context_locations
  has_many :capabilities, through: :context_capabilities
  has_many :topics,       through: :context_topics

  has_rich_text :description

  scope :template, -> { where(workspace: nil) }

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

  after_initialize :_set_defaults
  before_save      :_ensure_workspace

  def self.filter_options
    {
      'All'            => nil,
      'Draft'          => 'draft',
      'Scheduled'      => 'scheduled',
      'Active'         => 'active',
      'Completed'      => 'completed',
      'Archived'       => 'archived',
      'By Status'      => Campaign.statuses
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
end
