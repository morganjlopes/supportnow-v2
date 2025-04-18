class Organizers::GiftCardsController < Organizers::BaseController
  before_action :set_gift_card, only: %i[ show edit update destroy ]

  def index
    @gift_cards = GiftCard.all
  end

  def show
  end

  def new
    @gift_card = GiftCard.new
  end

  def edit
  end

  def create
    @gift_card = GiftCard.new(gift_card_params)

    respond_to do |format|
      if @gift_card.save
        format.html { redirect_to @gift_card, notice: "Gift card was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @gift_card.update(gift_card_params)
        format.html { redirect_to @gift_card, notice: "Gift card was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @gift_card.destroy!

    respond_to do |format|
      format.html { redirect_to gift_cards_path, status: :see_other, notice: "Gift card was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_gift_card
      @gift_card = GiftCard.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def gift_card_params
      params.expect(gift_card: [ :provider, :provider_reference_id, :provider_metadata_json, :created_by_id, :merchant_id, :donation_id, :donatable_id, :beneficiary_id, :task_type_id, :claimed_by_id, :claimed_at, :claim_url, :expires_at, :delivery_method, :token, :opening_balance_in_cents, :current_balance_in_cents, :status, :currency_code, :slug, :uuid ])
    end
end
