class Users::ChatsController < ApplicationController
  before_action :authenticate_user!
  add_breadcrumb "Chats", :users_chats_path
  before_action :set_chat, only: %i[ show edit update destroy ]

  def index
    redirect_to users_chat_path(current_user.chats.first)
  end

  def show
  end

  def new
    @chat = Chat.new(visibility: :private)
    add_breadcrumb "New Chat", new_users_chat_path
  end

  def edit
    add_breadcrumb "Edit Chat", edit_users_chat_path(@chat)
  end

  def create
    @chat = current_user.created_chats.new(chat_params)

    respond_to do |format|
      if @chat.save
        format.html { redirect_to [:users, @chat], notice: "Chat was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @chat.update(chat_params)
        format.html { redirect_to [:users, @chat], notice: "Chat was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @chat.destroy!

    respond_to do |format|
      format.html { redirect_to users_chats_path, status: :see_other, notice: "Chat was successfully destroyed." }
    end
  end

  private
    def set_chat
      @chat = Chat.find(params.expect(:id))
    end

    def chat_params
      params.expect(chat: [
        :name,
        :slug,
        :visibility,
        user_ids: [],
      ])
    end
end
