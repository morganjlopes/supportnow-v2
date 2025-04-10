class Location < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  has_many :context_locations, as: :context, dependent: :destroy
  has_many :workspaces,        through: :context_locations, source: :context, source_type: 'Workspace'
  has_many :entities,          through: :context_locations, source: :context, source_type: 'Entity'
  
  has_rich_text :description

  enum :location_type, { 
    country:      0,
    state:        1,
    county:       2,
    city:         3,
    neighborhood: 4
  }

  default_scope { order(:name) }

  pg_search_scope :contains, 
                  against: [
                    :name
                  ],
                  associated_against: {
                    entities: [:name],
                    rich_text_description: [:body]
                  },
                  using: {
                    tsearch: { prefix: true }
                  }

  validates :name,          presence: true, uniqueness: { scope: :parent_id }
  validates :location_type, presence: true

  def admin_export_attributes
    {
      id:            id,
      name:          name,
      slug:          slug,
      parent_id:     parent_id,
      location_type: location_type,
      parent_name:   parent&.name
    }
  end

  def self.to_csv
    CSV.generate(headers: true) do |csv|
      csv << self.first.admin_export_attributes.keys
      all.each do |topic|
        csv << topic.admin_export_attributes.values
      end
    end
  end

  def self.filter_options
    {
      'All'           => nil,
      'Countries'     => 'country',
      'States'        => 'state',
      'Cities'        => 'city',
      # 'By Country'    => self.country
    }
  end
end
