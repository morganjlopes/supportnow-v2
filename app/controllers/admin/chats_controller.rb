class Admin::ChatsController < Admin::BaseController
  add_breadcrumb "Chats", :admin_chats_path
  before_action :set_chat, only: %i[ show edit update destroy ]

  def index
    @chats        = _process_searchable_params(Chat.all)
    @pagy, @chats = pagy(@chats)
  end

  def show
  end

  def new
    @chat = Chat.new
    add_breadcrumb "New Chat", new_admin_chat_path
  end

  def edit
    add_breadcrumb "Edit Chat", edit_admin_chat_path(@chat)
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
      add_breadcrumb @chat.name, admin_chat_path(@chat)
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
