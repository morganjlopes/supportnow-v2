class RecurringSchedule < ApplicationRecord
  belongs_to :scheduleable,   polymorphic: true
  belongs_to :scheduled_from, polymorphic: true, optional: true
  belongs_to :created_by,     class_name: 'User', optional: true
  belongs_to :user

  attr_accessor :current_run_at

  enum :frequency, {
    daily: 0,
    weekly: 1,
    monthly: 2,
    yearly: 3
  }, prefix: true

  enum :kind, {
    task:     0,
    reminder: 1,
    donation: 2,
  }

  before_save :_ensure_next_run_at

  def name
    scheduled_from.name
  end

  private

  def _ensure_next_run_at
    should_run = is_active && 
                 (next_run_at.nil? || next_run_at < Time.now) &&
                 (end_at.nil? || end_at > Time.now)

    potential_date = self.current_run_at || Time.now

    if should_run
      case frequency
      when 'daily'
        potential_date += 1.day
      when 'weekly'
        potential_date += 1.week
      when 'monthly'
        potential_date += 1.month
      when 'yearly'
        potential_date += 1.year
      end
    end

    if end_at.nil? || potential_date > end_at
      self.next_run_at = potential_date.beginning_of_day
    end
  end

end
