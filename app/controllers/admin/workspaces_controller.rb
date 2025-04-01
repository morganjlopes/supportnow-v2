class Admin::WorkspacesController < Admin::BaseController
  add_breadcrumb "Workspaces", :admin_workspaces_path
  before_action :set_workspace, only: %i[ show edit update destroy ]

  def index
    @workspaces        = _process_searchable_params(Workspace.all)
    @pagy, @workspaces = pagy(@workspaces)
  end

  def show
  end

  def new
    @workspace = Workspace.new
    add_breadcrumb "New", new_admin_workspace_path(@workspace)
  end

  def edit
    add_breadcrumb "Edit", edit_admin_workspace
  end

  def create
    @workspace = Workspace.new(workspace_params)

    respond_to do |format|
      if @workspace.save
        format.html { redirect_to @workspace, notice: "Workspace was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @workspace.update(workspace_params)
        format.html { redirect_to @workspace, notice: "Workspace was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @workspace.destroy!

    respond_to do |format|
      format.html { redirect_to workspaces_path, status: :see_other, notice: "Workspace was successfully destroyed." }
    end
  end

  private
    def set_workspace
      @workspace = Workspace.find(params.expect(:id))
      add_breadcrumb @workspace.name, admin_workspace_path(@workspace)
    end

    def workspace_params
      params.expect(workspace: [
        :name,
        :slug,
        :urgency,
        :description,
        :how_did_you_hear_about_us,
        :is_spam,
        :archived_at,
        location_ids: [],
        capability_ids: [],
        topic_ids: [],
      ])
    end
end
