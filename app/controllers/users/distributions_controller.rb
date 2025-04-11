class Users::DistributionsController < ApplicationController
  before_action :set_distribution, only: %i[ show edit update destroy ]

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
