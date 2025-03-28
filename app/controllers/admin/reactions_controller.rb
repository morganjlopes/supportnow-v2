class Admin::ReactionsController < Admin::BaseController
  add_breadcrumb "Reactions", :admin_reactions_path
  before_action :set_reaction, only: %i[ show destroy ]

  def index
    @reactions        = _process_searchable_params(Reaction.all)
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
