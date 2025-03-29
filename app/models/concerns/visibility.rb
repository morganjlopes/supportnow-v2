module Visibility
  extend ActiveSupport::Concern
 
  included do
    enum :visibility, {
      public:  0,
      private: 1,
      hidden:  2,
    }, prefix: true
  end
end
