class Organizers::WorkspacesController < Organizers::BaseController
  skip_before_action :_set_workspace
  before_action :set_workspace, only: %i[ show edit update destroy ]

  def index
    @workspaces = Workspace.all
  end

  def show
  end

  def new
    @workspace = Workspace.new
  end

  def edit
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
      add_breadcrumb @workspace.name, :organizers_workspace_path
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
