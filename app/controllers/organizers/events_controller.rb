class Organizers::EventsController < Organizers::BaseController
  helper_method :form_scope_for
  before_action :set_event, only: %i[ show edit update destroy ]

  def index
    @events        = _process_searchable_params(@workspace.events)
    @pagy, @events = pagy(@events)
  end

  def show
  end

  def new
    @event = @workspace.events.new
  end

  def edit
  end

  def create
    @event = @workspace.events.new(event_params)

    respond_to do |format|
      if @event.save
        format.html { redirect_to edit_organizers_workspace_event_path(@workspace, @event), notice: "event was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to edit_organizers_workspace_event_path(@workspace, @event), notice: "event was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to organizers_workspace_events_path(@workspace), status: :see_other, notice: "event was successfully destroyed." }
    end
  end

  private
    def set_event
      @event = @workspace.events.find(params.expect(:id))
    end

    def event_params
      params.expect(post: [ 
        :workspace_id,
        :name,
        :content,
      ])
    end
end
