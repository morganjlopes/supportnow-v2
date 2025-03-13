class Admin::TaskTypesController < Admin::BaseController
  add_breadcrumb "Todo Type", :admin_task_types_path
  before_action :set_task_type, only: %i[ show edit update destroy ]

  def index
    @task_types = TaskType.all
    @task_types = @task_types.send(params[:scope])               if params[:scope].present?
    @task_types = @task_types.contains(params[:q])               if params[:q].present?
    @task_types = @task_types.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
  end

  def show
  end

  def new
    @task_type = TaskType.new
    add_breadcrumb "New #{t('task_types.name').pluralize}", new_admin_task_type_path
  end

  def edit
    add_breadcrumb "Edit #{t('task_types.name').pluralize}", edit_admin_task_type_path(@task_type)
  end

  def create
    @task_type = TaskType.new(task_type_params)

    respond_to do |format|
      if @task_type.save
        format.html { redirect_to [:admin, @task_type], notice: "#{t('task_types.name').pluralize} was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task_type.update(task_type_params)
        format.html { redirect_to [:admin, @task_type], notice: "#{t('task_types.name').pluralize} was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task_type.destroy!

    respond_to do |format|
      format.html { redirect_to admin_task_types_path, status: :see_other, notice: "#{t('task_types.name').pluralize} was successfully destroyed." }
    end
  end

  private
    def set_task_type
      @task_type = TaskType.find(params.expect(:id))
      add_breadcrumb @task_type.name, [:admin, @task_type]
    end

    def task_type_params
      params.expect(task_type: [
        :name,
        :position,
        :is_public,
        :slug,
      ])
    end
end
