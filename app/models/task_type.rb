class TaskType < ApplicationRecord
  include PgSearch::Model
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  default_scope { order(:position) }
  acts_as_list
  audited

  has_many :merchants
  
  validates :name, presence: true
  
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
