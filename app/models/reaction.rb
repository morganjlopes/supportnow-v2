class Reaction < ApplicationRecord
  include PgSearch::Model
  belongs_to :reactable, polymorphic: true
  belongs_to :user

  validates :emoji, presence: true, uniqueness: { scope: %i[reactable_id reactable_type user_id] }

  pg_search_scope :contains, 
                  against: [
                    :unified,
                    :keywords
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
