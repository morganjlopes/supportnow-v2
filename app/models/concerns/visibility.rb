module Visibility
  extend ActiveSupport::Concern
 
  included do
    enum :visibility, {
      public:        0,
      authenticated: 1,
      private:       2,
      hidden:        3,
    }, prefix: true
  end
end
