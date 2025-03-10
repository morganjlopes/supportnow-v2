class Location < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :parent, class_name: "Location", optional: true
  
  has_many :subordinates, class_name: "Location", foreign_key: :parent_id

  enum :location_type, { 
    country:      0,
    state:        1,
    county:       2,
    city:         3,
    neighborhood: 4
  }
  
  has_rich_text :description

  default_scope { order(:name) }

  scope :primary,           -> { where(parent_id: nil) }
  scope :subordinates,      -> { where.not(parent_id: nil) }
  scope :with_subordinates, -> { includes(:subordinates).where.not(subordinates: { id: nil }) }

  validates :name,          presence: true, uniqueness: { scope: :parent_id }
  validates :location_type, presence: true

  def label
    arry = parent_hierarchy.map(&:name)
    arry << name
    arry.join(" / ")
  end

  def parent_hierarchy
    parent ? [parent.parent_hierarchy, parent].flatten : []
  end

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
      'By Country'    => Location.country
    }
  end
end
