class TaskOffer < ApplicationRecord
  belongs_to :offerable,   optional: true, polymorphic: true
  belongs_to :user,        optional: true
  belongs_to :task,        optional: true
  belongs_to :task_type,   optional: true
  belongs_to :accepted_by, optional: true, class_name: 'User'

  AVAILABLE_DAY_OPTIONS = [
    :sunday,
    :monday,
    :tuesday,
    :wednesday,
    :thursday,
    :friday,
    :saturday
  ]

  AVAILABLE_TIME_OPTIONS = [
    :morning,
    :afternoon,
    :evening,
    :night
  ]

  validates :name, presence: true

  before_validation :_sanitize_availablity

  def self.filter_options
    {
      "All" => nil,
      "Recent" => "recent",
    }
  end

  private

  def _sanitize_availablity
    self.available_times  = Array(available_times).reject(&:blank?)
    self.available_days   = Array(available_days).reject(&:blank?)
    self.available_dates  = Array(available_dates).reject(&:blank?)
  end
end
