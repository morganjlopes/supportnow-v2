class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  include Pagy::Backend

  def _track_action
    # WIP - Decide on event schema
    # ahoy.track "Ran action", request.path_parameters
  end

  def _process_searchable_params(collection)
    return collection unless collection.respond_to?(:filter_options)

    @parent    = collection.find(params[:parent])              if params[:parent].present?
    collection = collection.where(parent: @parent)             if @parent.present?

    collection = collection.send(params[:scope])               if params[:scope].present?
    collection = collection.contains(params[:q])               if params[:q].present?
    collection = collection.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?

    collection
  end
end
