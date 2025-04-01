class Admin::PathwayStepsController < Admin::BaseController
  before_action :set_pathway_step

  def index
    @pathway_steps = PathwayStep.all
  end

  def show
  end

  def new
    @pathway_step = PathwayStep.new
    add_breadcrumb "New", new_admin_pathway_step_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_pathway_step_path(@pathway_step)
  end

  def create
    @pathway_step = PathwayStep.new(pathway_step_params)

    respond_to do |format|
      if @pathway_step.save
        format.html { redirect_to [:admin, @pathway_step], notice: "Pathway step was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @pathway_step.update(pathway_step_params)
        format.html { redirect_to [:admin, @pathway_step], notice: "Pathway step was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @pathway_step.destroy!

    respond_to do |format|
      format.html { redirect_to admin_pathway_steps_path, status: :see_other, notice: "Pathway step was successfully destroyed." }
    end
  end

  private
    def set_pathway_step
      @pathway_step = PathwayStep.find(params.expect(:id))
      @pathway      = @pathway_step.pathway

      add_breadcrumb "Pathways", :admin_pathways_path
      add_breadcrumb @pathway.name, [:admin, @pathway]
      add_breadcrumb @pathway_step.name, [:admin, @pathway_step]
    end

    def pathway_step_params
      params.expect(pathway_step: [
        :pathway_id,
        :name,
        :position,
        :partial,
        :is_required,
        :progress_percentage,
        :slug,
      ])
    end
end
