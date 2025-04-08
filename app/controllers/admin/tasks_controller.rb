class Admin::TasksController < Admin::BaseController
  before_action :set_task, only: %i[ show edit update destroy ]

  def index
    @tasks        = _process_searchable_params(Task.all)
    @pagy, @tasks = pagy(@tasks)
  end

  def show
  end

  def new
    @task = Task.new
  end

  def edit
  end

  def create
    @task = Task.new(task_params)

    respond_to do |format|
      if @task.save
        format.html { redirect_to @task, notice: "Task was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task.update(task_params)
        format.html { redirect_to @task, notice: "Task was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task.destroy!

    respond_to do |format|
      format.html { redirect_to tasks_path, status: :see_other, notice: "Task was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_task
      @task = Task.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def task_params
      params.expect(task: [
        :taskable_id,
        :taskable_type,
        :task_type_id,
        :task_list_id,
        :visibility,
        :name,
        :description,
        :instructions,
        :start_at,
        :end_at,
        :completed_at,
        :position,
        :priority,
        :enable_autoaccept,
        :enable_multiple_users,
        :autoaccept_users_limit,
        :financial_goal_in_dollars,
        :created_by_id,
        :completed_by_id,
        :timezone,
        :uuid,
        :slug,
      ])
    end
end
