class Organizers::BaseController < ApplicationController
  add_breadcrumb "Workspaces", :organizers_workspaces_path
  layout "organizers"
  before_action :_set_workspace

  def _set_workspace
    @workspace = Workspace.find(params[:workspace_id]) if params[:workspace_id]
    add_breadcrumb "Workspaces", organizers_workspace_path(@workspace)
  end
end
