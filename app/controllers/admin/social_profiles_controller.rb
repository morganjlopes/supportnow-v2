class Admin::SocialProfilesController < Admin::BaseController
  add_breadcrumb "Social Profiles", :admin_social_profiles_path
  before_action :set_social_profile, only: %i[ show edit update destroy ]

  def index
    @social_profiles        = SocialProfile.all
    @social_profiles        = @social_profiles.send(params[:scope])               if params[:scope].present?
    @social_profiles        = @social_profiles.contains(params[:q])               if params[:q].present?
    @social_profiles        = @social_profiles.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @social_profiles = pagy(@social_profiles)
  end

  def show
  end

  def new
    @social_profile = SocialProfile.new
    add_breadcrumb "New", new_admin_social_profile_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_social_profile_path(@social_profile)
  end

  def create
    @social_profile = SocialProfile.new(social_profile_params)

    respond_to do |format|
      if @social_profile.save
        format.html { redirect_to [:admin, @social_profile], notice: "Social profile was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @social_profile.update(social_profile_params)
        format.html { redirect_to [:admin, @social_profile], notice: "Social profile was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @social_profile.destroy!

    respond_to do |format|
      format.html { redirect_to admin_social_profiles_path, status: :see_other, notice: "Social profile was successfully destroyed." }
    end
  end

  private
    def set_social_profile
      @social_profile = SocialProfile.find(params.expect(:id))
      add_breadcrumb @social_profile.name, admin_social_profile_path(@social_profile)
    end

    def social_profile_params
      params.expect(social_profile: [
        :profilable_id,
        :profilable_type,
        :brand,
        :url,
        :bio,
        :username,
        :photo_url
      ])
    end
end
