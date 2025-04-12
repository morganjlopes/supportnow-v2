class Users::DonationsController < ApplicationController
  before_action :set_donation, only: %i[ show ]

  def index
    @donations = current_user.donations
  end

  def show
  end

  private
    def set_donation
      @donation = current_user.donations.find(params.expect(:id))
    end
end
