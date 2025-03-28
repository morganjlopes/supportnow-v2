class Admin::MessagesController < Admin::BaseController
  before_action :set_message, only: %i[ show edit update destroy ]

  def index
    @messages        = _process_searchable_params(Message.all)
    @pagy, @messages = pagy(@messages)
  end

  def show
  end

  def new
    @message = Message.new
  end

  def edit
  end

  def create
    @message = Message.new(message_params)

    respond_to do |format|
      if @message.save
        format.html { redirect_to [:admin, @message], notice: "Message was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @message.update(message_params)
        format.html { redirect_to [:admin, @message], notice: "Message was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @message.destroy!

    respond_to do |format|
      format.html { redirect_to admin_messages_path, status: :see_other, notice: "Message was successfully destroyed." }
    end
  end

  private
    def set_message
      @message = Message.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def message_params
      params.expect(message: [
        :parent_id,
        :messageable_id,
        :messageable_type,
        :user_id,
        :status,
        :is_pinned
      ])
    end
end
