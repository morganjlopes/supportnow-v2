class TaskType < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  validates :name, presence: true

  default_scope { order(:position) }

  def self.filter_options
    {
      'All' => nil,
    }
  end
end
