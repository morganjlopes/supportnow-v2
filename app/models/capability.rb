class Capability < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  include Visibility

  extend FriendlyId
  friendly_id :name


  default_scope { order(:position) }
  acts_as_list scope: :parent
  audited

  has_many :context_capacilities, as: :context, dependent: :destroy
  has_many :workspaces,           through: :context_capacilities
  has_many :entities,             through: :context_locations

  has_rich_text :description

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
