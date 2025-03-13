class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  include Pagy::Backend

  def _track_action
    # WIP - Decide on event schema
    # ahoy.track "Ran action", request.path_parameters
  end
end
