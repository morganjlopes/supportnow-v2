class Admin::MerchantsController < Admin::BaseController
  before_action :set_merchant, only: %i[ show edit update destroy ]

  def index
    @merchants = Merchant.all
  end

  def show
  end

  def new
    @merchant = Merchant.new
  end

  def edit
  end

  def create
    @merchant = Merchant.new(merchant_params)

    respond_to do |format|
      if @merchant.save
        format.html { redirect_to [:admin, @merchant], notice: "Merchant was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @merchant.update(merchant_params)
        format.html { redirect_to [:admin, @merchant], notice: "Merchant was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @merchant.destroy!

    respond_to do |format|
      format.html { redirect_to admin_merchants_path, status: :see_other, notice: "Merchant was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_merchant
      @merchant = Merchant.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def merchant_params
      params.expect(merchant: [
        :name,
        :description,
        :website_url,
        :provider,
        :provider_metadata_json,
        :available_cards_json,
        :categories_json,
        :min_card_value,
        :max_card_value,
        :is_active,
        :slug
      ])
    end
end
