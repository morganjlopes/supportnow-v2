class TaskList < ApplicationRecord
  include PgSearch::Model
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  audited

  belongs_to :listable,   polymorphic: true,    optional: true
  belongs_to :created_by, class_name: 'User', optional: true

  has_many :tasks, dependent: :destroy

  accepts_nested_attributes_for :tasks, allow_destroy: true

  has_rich_text :description

  validates :name, presence: true, uniqueness: { scope: [:listable_id, :listable_type] }

  def self.filter_options
    {
      'All' => 'all',
      'Recent' => 'recent',
    }
  end
end
