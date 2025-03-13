class Capability < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid

  extend FriendlyId
  friendly_id :name

  audited

  has_rich_text :description

  enum :visibility, {
    public:  0,
    private: 1,
    hidden:  2,
  }, prefix: true

  default_scope { order(:position) }

  pg_search_scope :contains, 
                  against: [
                    :name
                  ],
                  using: {
                    tsearch: { prefix: true }
                  }

  validates :name, presence: true, uniqueness: { scope: :parent_id }

  before_validation :_sanitize_jsonb_values
  
  def self.applies_to_options
    ["user", "workspace", "campaign"]
  end

  def self.filter_options
    {
      "All" => nil,
      "Primary" => "primary",
    }
  end

  private

  def _sanitize_jsonb_values
    applies_to.reject!(&:empty?)
  end
end
