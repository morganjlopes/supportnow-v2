class Admin::LocationsController < Admin::BaseController
  add_breadcrumb "Locations", :admin_locations_path
  before_action :set_location, only: %i[ show edit update destroy ]

  def index
    @locations        = Location.all
    @parent           = Location.find(params[:parent])                if params[:parent].present?
    @locations        = @locations.where(parent: @parent)             if @parent.present?
    @locations        = @locations.send(params[:scope])               if params[:scope].present?
    @locations        = @locations.contains(params[:q])               if params[:q].present?
    @locations        = @locations.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @locations = pagy(@locations)
    
    respond_to do |format|
      format.html
      format.csv { send_data @locations.to_csv, filename: "locations-#{Time.now.to_i}.csv" }
    end
  end

  def show
  end

  def new
    @location = Location.new
    add_breadcrumb "New", new_admin_location_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_location_path(@location)
  end

  def create
    @location = Location.new(location_params)

    respond_to do |format|
      if @location.save
        format.html { redirect_to [:admin, @location], notice: "Location was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @location.update(location_params)
        format.html { redirect_to [:admin, @location], notice: "Location was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @location.destroy!

    respond_to do |format|
      format.html { redirect_to locations_path, status: :see_other, notice: "Location was successfully destroyed." }
    end
  end

  private
    def set_location
      @location = Location.find(params.expect(:id))
      add_breadcrumb @location.name, [:admin, @location]
    end

    def location_params
      params.expect(location: [
        :name,
        :abbreviation,
        :location_type,
        :description,
        :parent_id,
        :slug,
      ])
    end
end
