class Organizers::DonationsController < Organizers::BaseController
  before_action :set_donation, only: %i[ show ]

  def index
    @donations = Donation.all
  end

  def show
  end

  private
    def set_donation
      @donation = Donation.find(params.expect(:id))
    end
end
