class Admin::GroupsController < Admin::BaseController
  add_breadcrumb "Groups", :admin_groups_path
  before_action :set_group, only: %i[ show edit update destroy ]

  def index
    @groups        = _process_searchable_params(Group.all)
    @pagy, @groups = pagy(@groups)
  end

  def show
  end

  def new
    @group = Group.new

    add_breadcrumb "New", new_admin_group_path(@group)
  end

  def edit
    add_breadcrumb "Edit", edit_admin_group_path(@group)
  end

  def create
    @group = Group.new(group_params)

    respond_to do |format|
      if @group.save
        format.html { redirect_to [:admin, @group], notice: "Group was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @group.update(group_params)
        format.html { redirect_to [:admin, @group], notice: "Group was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @group.destroy!

    respond_to do |format|
      format.html { redirect_to groups_path, status: :see_other, notice: "Group was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_group
      @group = Group.find(params.expect(:id))
      add_breadcrumb @group.name, admin_group_path(@group)
    end

    # Only allow a list of trusted parameters through.
    def group_params
      params.expect(group: [
        :workspace_id,
        :name,
        :description,
        :slug,
        :color_hex,
        :group_type
      ])
    end
end
