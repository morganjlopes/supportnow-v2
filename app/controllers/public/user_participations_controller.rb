class Public::UserParticipationsController < ApplicationController
  before_action :authenticate_user!
  before_action :_set_participatable

  def new
    if @participatable.user_participations.find_or_create_by(user: current_user)
      redirect_to @participatable, notice: 'You have successfully subscribed to this campaign.'
    else
      redirect_to @participatable, alert: 'There was an error subscribing to this campaign.'
    end
  end

  def destroy
    if @participatable.user_participations.where(user: current_user).destroy_all
      redirect_to @participatable, notice: 'You have successfully unsubscribed from this campaign.'
    else
      redirect_to @participatable, alert: 'There was an error unsubscribing from this campaign.'
    end
  end

  private

  def _set_participatable
    @participatable = params[:participatable_type].constantize.find(params[:participatable_id])
  end
end
