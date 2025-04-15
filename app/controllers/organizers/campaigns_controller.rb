class Organizers::CampaignsController < Organizers::BaseController
  before_action :authenticate_user!
  before_action :set_campaign, only: %i[ show edit update destroy ]

  def index
    @campaigns        = _process_searchable_params(@workspace.campaigns.all)
    @pagy, @campaigns = pagy(@campaigns)
  end

  def show
  end

  def new
    @campaign = @workspace.campaigns.new
  end

  def edit
  end

  def create
    @campaign           = current_user.created_campaigns.new(campaign_params)
    @campaign.workspace = @workspace

    respond_to do |format|
      if @campaign.save
        format.html { redirect_to @campaign, notice: "Campaign was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @campaign.update(campaign_params)
        format.html { redirect_to @campaign, notice: "Campaign was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @campaign.destroy!

    respond_to do |format|
      format.html { redirect_to campaigns_path, status: :see_other, notice: "Campaign was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_campaign
      @campaign = @workspace.campaigns.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def campaign_params
      params.expect(campaign: [
        :name,
        :slug,
        :uuid,
        :visibility,
        :is_priority,
        :base_processing_fee_percentage,
        :base_roundup_percentage,
        :base_donation_schedule_fee_percentage,
        :base_donation_schedule_fee_in_dollars,
        :base_donation_schedule_fee_type,
        :default_donation_amount_in_dollars,
        :default_locale,
        :default_timezone,
        :currency_code,
        :video_url,
        :auto_accept_users,
        :start_at,
        :end_at,
        :enable_financial_goal,
        :financial_goal_in_dollars,
        :status,
        capability_ids: [],
      ])
    end
end
