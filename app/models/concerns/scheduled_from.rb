module ScheduledFrom
  extend ActiveSupport::Concern
 
  included do
    has_many :recurring_schedules, as: :scheduled_from, dependent: :destroy

    accepts_nested_attributes_for :recurring_schedules, allow_destroy: true
  end

  def create_schedule!(scheduled_creator, frequency = 'monthly')
    kind = self.class.name.demodulize.underscore
  
    scheduleable =
      respond_to?(:task_list) ? task_list :
      respond_to?(:remindable) ? remindable :
      raise(ArgumentError, "No associated scheduleable (task_list or remindable) found for #{kind}")
  
    scheduled_user = try(:user).presence || scheduled_creator
  
    current_run_at =
      if respond_to?(:remind_at)
        remind_at
      else
        Time.current
      end
  
    recurring_schedules.create!(
      scheduleable:     scheduleable,
      kind:             kind,
      frequency:        frequency,
      user:             scheduled_user,
      created_by:       scheduled_creator,
      start_at:         Time.current,
      current_run_at:   current_run_at,
      meta_data:        _schedule_metadata
    )
  end
  
  private
  
  def _schedule_metadata
    # Override this method in each model to whitelist what goes into meta_data
    defined?(schedule_attribute_keys) ? attributes.slice(*self.class.schedule_attribute_keys) : attributes
  end

end
