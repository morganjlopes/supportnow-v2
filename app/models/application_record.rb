class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  scope :contains, -> (q) { where("name iLIKE ?", "%#{q}%") }
  scope :recent, -> { where('created_at > ?', 1.month.ago) }
end
