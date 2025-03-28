class Admin::CapabilitiesController < Admin::BaseController
  add_breadcrumb "Capabilities", :admin_capabilities_path
  before_action :set_capability, only: %i[ show edit update destroy ]

  def index
    @capabilities        = _process_searchable_params(Capability.all)
    @pagy, @capabilities = pagy(@capabilities)
  end

  def show
  end

  def new
    @capability = Capability.new
    add_breadcrumb "New Capability", new_admin_capability_path
  end

  def edit
    add_breadcrumb "Edit Capability", edit_admin_capability_path(@capability)
  end

  def create
    @capability = Capability.new(capability_params)

    respond_to do |format|
      if @capability.save
        format.html { redirect_to [:admin, @capability], notice: "Capability was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @capability.update(capability_params)
        format.html { redirect_to [:admin, @capability], notice: "Capability was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @capability.destroy!

    respond_to do |format|
      format.html { redirect_to admin_capabilities_path, status: :see_other, notice: "Capability was successfully destroyed." }
    end
  end

  private
    def set_capability
      @capability = Capability.find(params.expect(:id))
      add_breadcrumb @capability.name, admin_capability_path(@capability)
    end

    def capability_params
      params.expect(capability: [
        :name,
        :slug,
        :visibility,
        :is_enabled,
        :position,
        :description,
        applies_to: [],
      ])
    end
end
