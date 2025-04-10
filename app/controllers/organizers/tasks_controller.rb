class Organizers::TasksController < Organizers::BaseController
  before_action :set_task, only: %i[ show edit update destroy ]

  def index
    @date          = params[:date] ? Date.parse(params[:date]) : Date.today
    @tasks         = _process_searchable_params(@workspace.all_tasks)
    @tasks_by_date = @tasks.group_by(&:start_on)
    @pagy, @tasks  = pagy(@tasks)
  end

  def show
  end

  def new
    @task_type = TaskType.find(params[:task_type]) if params[:task_type].present?
    @task      = Task.new(task_type: @task_type)
    @task.build_recurring_schedule(scheduleable: @workspace.task_lists.first)
  end

  def edit
  end

  def create
    @task           = Task.new(task_params)
    @task.task_list = @workspace.task_lists.first

    respond_to do |format|
      if @task.save
        format.html { redirect_to [:organizers, @workspace, @task.task_list], notice: "Task was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task.update(task_params)
        format.html { redirect_to [:organizers, @workspace, @task.task_list], notice: "Task was successfully updated." }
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
        recurring_schedule_attributes: [[
          :id,
          :scheduleable_id,
          :scheduleable_type,
          :scheduled_from_id,
          :scheduled_from_type,
          :created_by_id,
          :user_id,
          :kind,
          :start_at,
          :end_at,
          :frequency,
          :date_of_year,
          :_destroy,
          days_of_week: [],
          days_of_month: [],
        ]]
      ])
    end
end
