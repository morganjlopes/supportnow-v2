class Public::CampaignsController < ApplicationController
  before_action :set_campaign, only: %i[ show ]

  def index
    @campaigns = Campaign.all
  end

  def show
  end

  def new
    @parent   = Campaign.find(params[:parent])
    @campaign = @parent.subordinates.new
  end

  def create
    @campaign = current_user.created_campaigns.new(campaign_params)
    @parent   = @campaign.parent
    
    if @campaign.save
      redirect_to @campaign, notice: "Campaign was successfully created."
    else
      render :new
    end
  end

  private
    def set_campaign
      @campaign = Campaign.find(params.expect(:id))
    end

    def campaign_params
      params.require(:campaign).permit(
        :name,
        :description,
        :parent_id,
        :start_at,
        :end_at
      )
    end
end
