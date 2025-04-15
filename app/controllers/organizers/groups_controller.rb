class Organizers::GroupsController < Organizers::BaseController
  before_action :set_group, only: %i[ show edit update destroy ]

  def index
    @groups        = _process_searchable_params(@workspace.groups.all)
    @pagy, @groups = pagy(@groups)
  end

  def show
  end

  def new
    @group = @workspace.groups.new
  end

  def edit
  end

  def create
    @group = @workspace.groups.new(group_params)

    respond_to do |format|
      if @group.save
        format.html { redirect_to [:organizers, @workspace, @group], notice: "Group was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @group.update(group_params)
        format.html { redirect_to [:organizers, @workspace, @group], notice: "Group was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @group.destroy!

    respond_to do |format|
      format.html { redirect_to organizers_workspace_groups_path(@workspace), status: :see_other, notice: "Group was successfully destroyed." }
    end
  end

  private
    def set_group
      @group = @workspace.groups.find(params.expect(:id))
    end

    def group_params
      params.expect(group: [ 
        :workspace_id,
        :name,
        :description,
        :slug,
        :uuid,
        :color_hex,
        :group_type,
        user_ids: []
      ])
    end
end
