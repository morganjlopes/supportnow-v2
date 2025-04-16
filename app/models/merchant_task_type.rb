class MerchantTaskType < ApplicationRecord
  belongs_to :merchant
  belongs_to :task_type
end
