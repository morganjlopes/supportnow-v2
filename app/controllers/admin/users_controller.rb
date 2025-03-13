class Admin::UsersController < Admin::BaseController
  add_breadcrumb "Users", :admin_users_path
  before_action :set_user, only: %i[ show edit update destroy ]

  def index
    @users        = User.all
    @users        = @users.send(params[:scope])               if params[:scope].present?
    @users        = @users.contains(params[:q])               if params[:q].present?
    @users        = @users.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @users = pagy(@users)
  end

  def show
  end

  def new
    @user = User.new
    @user.social_profiles.build
    add_breadcrumb "New User", new_admin_user_path
  end

  def edit
    @user.build_mailing_address unless @user.mailing_address.present?
    add_breadcrumb "Edit User", edit_admin_user_path(@user)
  end

  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to [:admin, @user], notice: "User was successfully created." }
      else
        format.html { render :new, status: :unprocessable_user }
      end
    end
  end

  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to [:admin, @user], notice: "User was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_user }
      end
    end
  end

  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to admin_Users_path, status: :see_other, notice: "User was successfully destroyed." }
    end
  end

  private
    def set_user
      @user = User.find(params.expect(:id))
      add_breadcrumb @user.name, admin_user_path(@user)
    end

    def user_params
      params.expect(user: [
        :first_name,
        :last_name,
        :username,
        mailing_address_attributes: [
          :id,
          :street_line_1,
          :street_line_2,
          :city,
          :state,
          :zip_code,
        ]
      ])
    end
end
