class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  scope :contains, -> (q) { where("name iLIKE ?", "%#{q}%") }
end
