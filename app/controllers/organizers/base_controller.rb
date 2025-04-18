class Organizers::BaseController < ApplicationController
  add_breadcrumb "Workspaces", :organizers_workspaces_path
  layout "organizers"
  before_action :_set_workspace
  before_action :_set_default_layout

  def _set_workspace
    @workspace = Workspace.find(params[:workspace_id]) if params[:workspace_id]
    add_breadcrumb @workspace.name, organizers_workspace_path(@workspace)
  end

  def _set_default_layout
    @layout = params[:layout] || "table"
  end

  def form_scope_for(post)
    type = post.post_type
    if post.new_record?
      send("organizers_workspace_#{type.pluralize}_path", post.postable)
    else
      send("organizers_workspace_#{type}_path", post.postable, post)
    end
  end
end
