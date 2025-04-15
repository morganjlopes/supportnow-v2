class Organizers::PostsController < Organizers::BaseController
  before_action :set_post, only: %i[ show edit update destroy ]

  def index
    @posts        = _process_searchable_params(@workspace.posts)
    @pagy, @posts = pagy(@posts)
  end

  def show
  end

  def new
    @post = @workspace.posts.new
  end

  def edit
  end

  def create
    @post = @workspace.posts.new(post_params)

    respond_to do |format|
      if @post.save
        format.html { redirect_to edit_organizers_workspace_post_path(@workspace, @post), notice: "post was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to edit_organizers_workspace_post_path(@workspace, @post), notice: "post was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @post.destroy!

    respond_to do |format|
      format.html { redirect_to organizers_workspace_posts_path(@workspace), status: :see_other, notice: "post was successfully destroyed." }
    end
  end

  private
    def set_post
      @post = @workspace.posts.find(params.expect(:id))
    end

    def post_params
      params.expect(post: [ 
        :workspace_id,
        :name,
        :content,
      ])
    end
end
