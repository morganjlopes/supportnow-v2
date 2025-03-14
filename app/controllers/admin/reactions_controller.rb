class Admin::ReactionsController < Admin::BaseController
  add_breadcrumb "Reactions", :admin_reactions_path
  before_action :set_reaction, only: %i[ show destroy ]

  def index
    @reactions  = Reaction.all
    @reactions  = @reactions.send(params[:scope])               if params[:scope].present?
    @reactions  = @reactions.contains(params[:q])               if params[:q].present?
    @reactions  = @reactions.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @reactions = pagy(@reactions)
  end

  def show
  end

  def destroy
    @reaction.destroy!

    respond_to do |format|
      format.html { redirect_to admin_reactions_path, status: :see_other, notice: "Reaction was successfully destroyed." }
    end
  end

  private
    def set_reaction
      @reaction = Reaction.find(params.expect(:id))
      add_breadcrumb @reaction.reactable&.name, admin_reaction_path(@reaction)
    end
end
