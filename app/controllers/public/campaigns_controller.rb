class Public::CampaignsController < ApplicationController
  before_action :set_campaign, only: %i[ show ]

  def index
    @campaigns = Campaign.all
  end

  def show
  end

  private
    def set_campaign
      @campaign = Campaign.find(params.expect(:id))
    end
end
