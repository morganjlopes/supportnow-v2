class Admin::TaskListsController < Admin::BaseController
  add_breadcrumb "Task Lists", :admin_task_lists_path
  before_action :set_task_list, only: %i[ show edit update destroy ]

  def index
    @task_lists        = _process_searchable_params(TaskList.all)
    @pagy, @task_lists = pagy(@task_lists)
  end

  def show
  end

  def new
    @task_list = TaskList.new
    add_breadcrumb "New", new_admin_task_list_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_task_list_path(@task_list)
  end

  def create
    @task_list = TaskList.new(task_list_params)

    respond_to do |format|
      if @task_list.save
        format.html { redirect_to [:admin, @task_list], notice: "Task list was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task_list.update(task_list_params)
        format.html { redirect_to [:admin, @task_list], notice: "Task list was successfully updated." }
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
      @task_list = TaskList.find(params.expect(:id))
      add_breadcrumb @task_list.name, [:admin, @task_list]
    end

    def task_list_params
      params.expect(task_list: [
        :listable_id,
        :listable_type,
        :name,
        :slug,
        :description
      ])
    end
end
