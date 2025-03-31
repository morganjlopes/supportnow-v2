class Admin::CampaignsController < Admin::BaseController
  add_breadcrumb "Campaigns", :admin_campaigns_path
  before_action :set_campaign, only: %i[ show edit update destroy ]

  def index
    @campaigns        = _process_searchable_params(Campaign.all)
    @pagy, @campaigns = pagy(@campaigns)
  end

  def show
  end

  def new
    @campaign = Campaign.new
    add_breadcrumb "New Campaign Template", new_admin_campaign_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_campaign_path(@campaign)
  end

  def create
    @campaign = current_user.created_campaigns.new(campaign_params)
    @campaign.skip_workspace = true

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
      @campaign = Campaign.find(params.expect(:id))
      add_breadcrumb @campaign.name, admin_campaign_path(@campaign)
    end

    # Only allow a list of trusted parameters through.
    def campaign_params
      params.expect(campaign: [
        :name,
        :slug,
        :description,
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
        :skip_workspace,
        :workspace_id,
        location_ids: [],
        topic_ids: [],
        capability_ids: [],
      ])
    end
end
