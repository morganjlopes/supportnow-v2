class Topic < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :parent, class_name: "Topic", optional: true
  
  has_many :subtopics, class_name: "Topic", foreign_key: :parent_id
  
  has_rich_text :description

  default_scope { order(:position, :name) }
  scope :primary,        -> { where(parent_id: nil) }
  scope :subtopics,      -> { where.not(parent_id: nil) }
  scope :with_subtopics, -> { includes(:subtopics).where.not(subtopics: { id: nil }) }
  
  validates :name, presence: true, uniqueness: true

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
      id:          id,
      name:        name,
      slug:        slug,
      position:    position,
      parent_id:   parent_id,
      parent_name: parent&.name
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
      'All'        => nil,
      'Primary'    => 'primary',
      'Subtopics'  => 'subtopics',
      'By Primary' => Topic.primary.with_subtopics
    }
  end
end
