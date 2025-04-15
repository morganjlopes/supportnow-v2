class Organizers::UsersController < Organizers::BaseController
  before_action :set_user, only: %i[ show edit update destroy ]

  def index
    @users        = _process_searchable_params(@workspace.users)
    @pagy, @users = pagy(@users)
  end

  def show
  end

  def new
    @user = @workspace.users.new
  end

  def edit
  end

  def create
    @user = @workspace.users.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to [:organizers, @workspace, @user], notice: "user was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to [:organizers, @workspace, @user], notice: "user was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to organizers_workspace_users_path(@workspace), status: :see_other, notice: "user was successfully destroyed." }
    end
  end

  private
    def set_user
      @user = @workspace.users.find(params.expect(:id))
    end

    def user_params
      params.expect(user: [ 
        :workspace_id,
        :name,
        :content,
      ])
    end
end
