class Admin::TopicsController < Admin::BaseController
  add_breadcrumb "Topics", :admin_topics_path
  before_action :set_topic, only: %i[ show edit update destroy ]

  def index
    @topics        = Topic.all
    @parent        = Topic.find(params[:parent])                if params[:parent].present?
    @topics        = @topics.where(parent: @parent)             if @parent.present?
    @topics        = @topics.send(params[:scope])               if params[:scope].present?
    @topics        = @topics.contains(params[:q])               if params[:q].present?
    @topics        = @topics.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @topics = pagy(@topics)
    
    respond_to do |format|
      format.html
      format.csv { send_data @topics.to_csv, filename: "topics-#{Time.now.to_i}.csv" }
    end
  end

  def show
  end

  def new
    @topic = Topic.new
    add_breadcrumb 'New', new_admin_topic_path(@topic)
  end

  def edit
    add_breadcrumb 'Edit', edit_admin_topic_path(@topic)
  end

  def create
    @topic = Topic.new(topic_params)

    respond_to do |format|
      if @topic.save
        format.html { redirect_to [:admin, @topic], notice: "Topic was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @topic.update(topic_params)
        format.html { redirect_to [:admin, @topic], notice: "Topic was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @topic.destroy!

    respond_to do |format|
      format.html { redirect_to admin_topics_path, status: :see_other, notice: "Topic was successfully destroyed." }
    end
  end

  private
    def set_topic
      @topic = Topic.find(params.expect(:id))
      add_breadcrumb @topic.name, admin_topic_path(@topic)
    end

    def topic_params
      params.expect(topic: [
        :name,
        :description,
        :parent_id,
        :slug,
        :position,
      ])
    end
end
