class TaskType < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  validates :name, presence: true

  default_scope { order(:position) }
  
  pg_search_scope :contains, 
                  against: [
                    :name
                  ],
                  using: {
                    tsearch: { prefix: true }
                  }

  def self.filter_options
    {
      'All' => nil,
    }
  end
end
