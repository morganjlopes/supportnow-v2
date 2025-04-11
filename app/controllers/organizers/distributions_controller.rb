class Organizers::DistributionsController < Organizers::BaseController
  before_action :set_distribution, only: %i[ show ]

  def index
    @distributions = Distribution.all
  end

  def show
  end

  private
    def set_distribution
      @distribution = Distribution.find(params.expect(:id))
    end
end
