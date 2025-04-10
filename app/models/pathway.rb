class Pathway < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  has_many :pathway_steps, dependent: :destroy
  has_many :pathway_runs,  dependent: :destroy

  accepts_nested_attributes_for :pathway_steps, allow_destroy: true

  validates :name, presence: true, uniqueness: true
  validates :pathable_type, presence: true, inclusion: { in: ->(_) { pathable_type_options } }

  def self.pathable_type_options
    [
      "Campaign",
      "Workspace"
    ]
  end
end
