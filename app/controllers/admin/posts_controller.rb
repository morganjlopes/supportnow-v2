class Admin::PostsController < Admin::BaseController
  add_breadcrumb "Posts", :admin_posts_path
  before_action :set_post, only: %i[ show edit update destroy ]

  def index
    @posts        = _process_searchable_params(Post.all)
    @pagy, @posts = pagy(@posts)
  end

  def show
  end

  def new
    @post = Post.new
    add_breadcrumb "New", new_admin_post_path
  end

  def edit
    @post.name = params[:name] if params[:name].present?
    
    add_breadcrumb "Edit", edit_admin_post_path(@post)
  end

  def create
    @post = Post.new(post_params)

    respond_to do |format|
      if @post.save
        format.html { redirect_to edit_admin_post_path(@post), notice: "Post was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html { redirect_to [:admin, @post], notice: "Post was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @post.destroy!

    respond_to do |format|
      format.html { redirect_to admin_posts_path, status: :see_other, notice: "Post was successfully destroyed." }
    end
  end

  private
    def set_post
      @post = Post.find(params.expect(:id))
      add_breadcrumb @post.name, admin_post_path(@post)
    end

    def post_params
      params.expect(post: [
        :name,
        :content,
        :slug,
        :parent_id,
        :post_type,
        :visibility,
        :is_pinned,
        :published_at,
        :tags_array,
        topic_ids: [],
        tags: []
      ])
    end
end
