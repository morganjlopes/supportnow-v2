class Admin::PathwaysController < Admin::BaseController
  add_breadcrumb "Pathways", :admin_pathways_path
  before_action :set_pathway, only: %i[ show edit update destroy ]

  def index
    @pathways = Pathway.all
  end

  def show
  end

  def new
    @pathway = Pathway.new
    add_breadcrumb "New", new_admin_pathway_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_pathway_path(@pathway)
  end

  def create
    @pathway = Pathway.new(pathway_params)

    respond_to do |format|
      if @pathway.save
        format.html { redirect_to [:admin, @pathway], notice: "Pathway was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @pathway.update(pathway_params)
        format.html { redirect_to [:admin, @pathway], notice: "Pathway was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @pathway.destroy!

    respond_to do |format|
      format.html { redirect_to admin_pathways_path, status: :see_other, notice: "Pathway was successfully destroyed." }
    end
  end

  private
    def set_pathway
      @pathway = Pathway.find(params.expect(:id))
      add_breadcrumb @pathway.name, [:admin, @pathway]
    end

    def pathway_params
      params.expect(pathway: [
        :name,
        :pathable_type,
        :description,
        :slug,
        pathway_steps_attributes: [[
          :id,
          :name,
          :position,
          :partial,
          :is_required,
          :progress_percentage,
          :_destroy
        ]]
      ])
    end
end
