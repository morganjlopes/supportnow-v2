class Topic < ApplicationRecord
  include Parentable
  include EnsureUuid
  extend FriendlyId
  friendly_id :name

  default_scope { order(:position) }
  acts_as_list scope: :parent
  audited

  has_many :context_topics, as: :context, dependent: :destroy
  has_many :workspaces,     through: :context_topics
  has_many :entities,       through: :context_topics
  has_many :posts,          through: :context_topics

  has_rich_text :description

  default_scope { order(:position, :name) }
  
  validates :name, presence: true, uniqueness: true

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
      'All'           => nil,
      'Primary'       => 'primary',
      'Subordinates'  => 'subordinates',
      # 'By Primary'    => Topic.primary.with_subordinates
    }
  end
end
