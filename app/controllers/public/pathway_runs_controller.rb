class Public::PathwayRunsController < ApplicationController
  before_action :set_hide_navigation
  before_action :set_pathway_run, only: %i[ show edit update destroy ]

  def index
    @pathway_runs = PathwayRun.all
  end

  def show
    # @hide_navigation                             = true
    @active_pathway_step_progress                = @pathway_run.current_pathway_step_progress
    @active_pathway_step_progress.update(started_at: Time.current) if @active_pathway_step_progress.present? && @active_pathway_step_progress.started_at.nil?
    @pathway_run.active_pathway_step_progress_id = @active_pathway_step_progress&.id
    
    @pathway_run.update(completed_at: Time.current) if @active_pathway_step_progress.nil?

    if @pathway_run.completed_at.present?
      redirect_to [:organizers, @pathway_run.pathable], notice: "You're ready to go!"
    end
  end

  def new
    @pathway     = Pathway.find(params[:pathway_id])
    @pathable    = @pathway.pathable_type.constantize.new
    @pathway_run = PathwayRun.new(
      pathway:  @pathway,
      pathable: @pathable,
      )
    @active_pathway_step_progress                = @pathway_run.first_pathway_step_progress
  end

  def edit
  end

  def create
    @pathway                         = Pathway.find(params[:pathway_run][:pathway_id])
    @pathway_run                     = PathwayRun.new(pathway: @pathway)
    @pathway_run.user                = current_user
    
    @pathway_run.pathable            = @pathway.pathable_type.constantize.new(pathway_run_params[:pathable_attributes])
    @pathway_run.pathable.created_by = current_user if defined?(@pathway_run.pathable.created_by)

    @pathway_run.assign_attributes(pathway_run_params)

    respond_to do |format|
      if @pathway_run.save! && @pathway_run.first_pathway_step_progress.complete!
        format.html { redirect_to @pathway_run, notice: "Pathway run was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    @pathway_run.pathable.assign_attributes(pathway_run_params[:pathable_attributes])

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
      @pathway_run     = PathwayRun.find(params.expect(:id))
      @pathway         = @pathway_run.pathway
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
        :active_pathway_step_progress_id,
        pathway_step_progresses_attributes: [
          :id,
          :pathway_step_id,
        ],
        pathable_attributes: permitted_pathable_attributes
      ])
    end

    def permitted_pathable_attributes
      case params[:pathway_run][:pathable_type]
      when "Campaign"
        [ :id, :name, :description, :featured_image ]
      when "Workspace"
        [ :id, :name, location_ids: [], topic_ids: [] ]
      else
        raise "PathwayRunController: Unknown pathable_type: #{params[:pathway_run][:pathable_type]}"
      end
    end

    def set_hide_navigation
      @hide_navigation = true
    end
end
