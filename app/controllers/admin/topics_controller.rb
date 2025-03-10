class Admin::TopicsController < Admin::BaseController
  before_action :set_topic, only: %i[ show edit update destroy ]

  def index
    @topics = Topic.all
    @topics = @topics.send(params[:scope]) if params[:scope].present?
  end

  def show
  end

  def new
    @topic = Topic.new
  end

  def edit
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
    end

    def topic_params
      params.expect(topic: [
        :name,
        :slug,
        :position,
      ])
    end
end
