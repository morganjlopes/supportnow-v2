class Public::ReactionsController < ApplicationController
  before_action :authenticate_user!
  before_action :_set_reactable

  def create
    @reaction          = @reactable.reactions.new(reaction_params)
    @reaction.user     = current_user
    @reaction.keywords = params[:reaction][:keywords]&.split(',')
    redirect_url       = params[:redirect_url].present? ? params[:redirect_url] : polymorphic_path(@reactable)

    matching_emojis = @reactable.reactions.where(user: current_user, emoji: @reaction.emoji)
    
    if matching_emojis.present?
      matching_emojis.destroy_all
    else
      @reaction.save
    end
    
    redirect_to redirect_url
  end

  private

  def _set_reactable
    @reactable = params[:reaction][:reactable_type].constantize.find(params[:reaction][:reactable_id])
  end

  def reaction_params
    params.require(:reaction).permit(
      :reactable_type,
      :reactable_id,
      :emoji,
      :unified,
      :keywords
    )
  end
end
