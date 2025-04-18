class Public::CampaignsController < ApplicationController
  before_action :set_campaign, only: %i[ show ]

  def index
    @campaigns = Campaign.all
  end

  def show
    @date          = params[:date].present? ? Date.parse(params[:date]) : Date.today
  end

  def new
    if params[:parent].present?
      @parent   = Campaign.find(params[:parent])
      @campaign = @parent.subordinates.new
    elsif params[:template].present?
      @template                   = Campaign.find(params[:template])
      @campaign                   = @template.dup
      @campaign.template_campaign = @template
    else
      @campaign = Campaign.new
    end
  end

  def create
    @campaign = current_user.created_campaigns.new(campaign_params)
    @parent   = @campaign.parent
    
    if @campaign.save!
      redirect_to @campaign, notice: "Campaign was successfully created."
    else
      render :new
    end
  end

  private
    def set_campaign
      @campaign = Campaign.find(params.expect(:id))
      @workspace = @campaign.workspace
    end

    def campaign_params
      params.require(:campaign).permit(
        :name,
        :description,
        :parent_id,
        :template_campaign_id,
        :start_at,
        :end_at
      )
    end
end
