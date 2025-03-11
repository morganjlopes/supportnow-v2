class Admin::EntitiesController < Admin::BaseController
  add_breadcrumb "Entities", :admin_entities_path
  before_action :set_entity, only: %i[ show edit update destroy ]

  def index
    @entities        = Entity.all
    @parent          = Entity.find(params[:parent])                 if params[:parent].present?
    @entities        = @entities.where(parent: @parent)             if @parent.present?
    @entities        = @entities.send(params[:scope])               if params[:scope].present?
    @entities        = @entities.contains(params[:q])               if params[:q].present?
    @entities        = @entities.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @entities = pagy(@entities)
  end

  def show
  end

  def new
    @entity = Entity.new
    @entity.social_profiles.build
    add_breadcrumb "New Entity", new_admin_entity_path
  end

  def edit
    add_breadcrumb "Edit Entity", edit_admin_entity_path(@entity)
  end

  def create
    @entity = Entity.new(entity_params)

    respond_to do |format|
      if @entity.save
        format.html { redirect_to [:admin, @entity], notice: "Entity was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @entity.update(entity_params)
        format.html { redirect_to [:admin, @entity], notice: "Entity was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @entity.destroy!

    respond_to do |format|
      format.html { redirect_to admin_entities_path, status: :see_other, notice: "Entity was successfully destroyed." }
    end
  end

  private
    def set_entity
      @entity = Entity.find(params.expect(:id))
      add_breadcrumb @entity.name, admin_entity_path(@entity)
    end

    def entity_params
      params.expect(entity: [
        :name,
        :slug,
        :description,
        :website_url,
        :contact_email,
        :contact_phone,
        :employee_count,
        :parent_id,
        location_ids: [],
        topic_ids: [],
        social_profiles_attributes: [[
          :id,
          :brand,
          :url,
          :_destroy
        ]]
      ])
    end
end
