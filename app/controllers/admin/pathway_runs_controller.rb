class Admin::PathwayRunsController < Admin::BaseController
  before_action :set_pathway_run, only: %i[ show edit update destroy ]

  def index
    @pathway_runs = PathwayRun.all
  end

  def show
  end

  def new
    @pathway_run = PathwayRun.new
  end

  def edit
  end

  def create
    @pathway_run = PathwayRun.new(pathway_run_params)

    respond_to do |format|
      if @pathway_run.save
        format.html { redirect_to @pathway_run, notice: "Pathway run was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @pathway_run.update(pathway_run_params)
        format.html { redirect_to @pathway_run, notice: "Pathway run was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @pathway_run.destroy!

    respond_to do |format|
      format.html { redirect_to pathway_runs_path, status: :see_other, notice: "Pathway run was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pathway_run
      @pathway_run = PathwayRun.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def pathway_run_params
      params.expect(pathway_run: [
        :pathable_id,
        :pathable_type,
        :pathway_id,
        :user_id,
        :started_at,
        :completed_at,
        :ahoy_visit_id
      ])
    end
end
