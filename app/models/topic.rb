class Topic < ApplicationRecord
  extend FriendlyId
  friendly_id :name

  belongs_to :parent, class_name: "Topic", optional: true
  
  has_many :subtopics, class_name: "Topic", foreign_key: :parent_id

  default_scope { order(:position, :name) }
  scope :primary,        -> { where(parent_id: nil) }
  scope :subtopics,      -> { where.not(parent_id: nil) }
  
  validates :name, presence: true, uniqueness: true

  def label
    arry = parent_hierarchy.map(&:name)
    arry << name
    arry.join(" / ")
  end

  def parent_hierarchy
    parent ? [parent.parent_hierarchy, parent].flatten : []
  end
end
