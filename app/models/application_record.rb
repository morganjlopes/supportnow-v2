class ApplicationRecord < ActiveRecord::Base
  VALID_URL_REGEX = /\A(http|https):\/\/[a-z0-9]+([\-\.]{1}[a-z0-9]+)*\.[a-z]{2,5}(:[0-9]{1,5})?(\/.*)?\z/ix
  
  primary_abstract_class

  scope :contains, -> (q) { where("name iLIKE ?", "%#{q}%") }
  scope :recent, -> { where('created_at > ?', 1.month.ago) }

  def convert_dollars_to_cents(dollars)
    (dollars.to_f * 100).round
  end

  def self.filter_options
    {
      'All' => 'all',
      'Recent' => 'recent',
    }
  end
end
