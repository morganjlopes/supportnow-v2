class Admin::ChatsController < Admin::BaseController
  add_breadcrumb "Chats", :admin_chats_path
  before_action :set_chat, only: %i[ show edit update destroy ]

  def index
    @chats        = Chat.all
    @chats        = @chats.send(params[:scope])               if params[:scope].present?
    @chats        = @chats.contains(params[:q])               if params[:q].present?
    @chats        = @chats.where(id: params[:ids].split(',')) if params[:ids]&.empty? || params[:ids]&.present?
    @pagy, @chats = pagy(@chats)
  end

  def show
  end

  def new
    @chat = Chat.new
    add_breadcrumb "New Chat", new_admin_chat_path
  end

  def edit
    add_breadcrumb "Edit Chat", edit_admin
  end

  def create
    @chat = Chat.new(chat_params)

    respond_to do |format|
      if @chat.save
        format.html { redirect_to [:admin, @chat], notice: "Chat was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @chat.update(chat_params)
        format.html { redirect_to [:admin, @chat], notice: "Chat was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @chat.destroy!

    respond_to do |format|
      format.html { redirect_to admin_chats_path, status: :see_other, notice: "Chat was successfully destroyed." }
    end
  end

  private
    def set_chat
      @chat = Chat.find(params.expect(:id))
    end

    def chat_params
      params.expect(chat: [
        :chattable_id,
        :chattable_type,
        :name,
        :slug,
        :visibility
      ])
    end
end
