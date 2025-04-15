class Organizers::TaskListsController < Organizers::BaseController
  before_action :set_task_list, only: %i[ show edit update destroy ]

  def index
    @task_lists        = _process_searchable_params(@workspace.all_task_lists)
    @pagy, @task_lists = pagy(@task_lists)
  end

  def show
    @page_title = @task_list.name
  end

  def new
    @task_list = @workspace.task_lists.new
  end

  def edit
  end

  def create
    @task_list = @workspace.task_lists.new(task_list_params)

    respond_to do |format|
      if @task_list.save
        format.html { redirect_to organizers_workspace_task_list_path(@task_list.listable, @task_list), notice: "Task list was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task_list.update(task_list_params)
        format.html { redirect_to organizers_workspace_task_list_path(@task_list.listable, @task_list), notice: "Task list was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task_list.destroy!

    respond_to do |format|
      format.html { redirect_to admin_task_lists_path, status: :see_other, notice: "Task list was successfully destroyed." }
    end
  end

  private
    def set_task_list
      @task_list = @workspace.all_task_lists.find(params.expect(:id))
    end

    def task_list_params
      params.expect(task_list: [
        :listable_id,
        :listable_type,
        :name,
        :slug,
        :uuid
      ])
    end
end
