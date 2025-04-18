class Organizers::UpdatesController < Organizers::BaseController
  helper_method :form_scope_for
  before_action :set_update, only: %i[ show edit update destroy ]

  def index
    @updates        = _process_searchable_params(@workspace.updates)
    @pagy, @updates = pagy(@updates)
  end

  def show
  end

  def new
    @update = @workspace.updates.new
  end

  def edit
  end

  def create
    @update = @workspace.updates.new(update_params)
    respond_to do |format|
      if @update.save
        format.html { redirect_to edit_organizers_workspace_update_path(@workspace, @update), notice: "update was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end
  
  def update
    respond_to do |format|
      if @update.update(update_params)
        format.html { redirect_to edit_organizers_workspace_update_path(@workspace, @update), notice: "update was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @update.destroy!

    respond_to do |format|
      format.html { redirect_to organizers_workspace_updates_path(@workspace), status: :see_other, notice: "update was successfully destroyed." }
    end
  end

  private
    def set_update
      @update = @workspace.updates.find(params.expect(:id))
    end

    def update_params
      params.expect(post: [ 
        :workspace_id,
        :name,
        :content,
      ])
    end
end
