class Organizers::DonationsController < Organizers::BaseController
  before_action :set_donation, only: %i[ show ]

  def index
    @donations        = _process_searchable_params(@workspace.donations.all)
    @pagy, @donations = pagy(@donations)
  end

  def show
  end

  private
    def set_donation
      @donation = Donation.find(params.expect(:id))
    end
end
