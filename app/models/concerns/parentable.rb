module Parentable
  extend ActiveSupport::Concern
 
  included do
    belongs_to :parent, class_name: self.name, optional: true
  
    has_many :subordinates, class_name: self.name, foreign_key: :parent_id

    scope :primary,           -> { where(parent_id: nil) }
    scope :subordinates,      -> { where.not(parent_id: nil) }
    scope :with_subordinates, -> { includes(:subordinates).where.not(subordinates: { id: nil }) }
  end

  def label
    arry = parent_hierarchy.map(&:name)
    arry << name
    arry.join(" / ")
  end

  def parent_hierarchy
    parent ? [parent.parent_hierarchy, parent].flatten : []
  end
end
