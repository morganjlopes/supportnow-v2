class Organizers::GrantsController < Organizers::BaseController
  helper_method :form_scope_for
  before_action :set_grant, only: %i[ show ]

  def index
    @grants        = _process_searchable_params(Post.where(post_type: 'grant'))
    @pagy, @grants = pagy(@grants)
  end

  def show
  end

  private
    def set_grant
      @grant = @workspace.grants.find(params.expect(:id))
    end
end
