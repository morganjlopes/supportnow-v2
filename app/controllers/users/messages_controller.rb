class Users::MessagesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_message, only: %i[ update destroy ]

  def create
    @message = current_user.messages.new(message_params)

    respond_to do |format|
      if @message.save!
        format.html { redirect_to polymorphic_url([:users, @message.messageable]), notice: "Message was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @message.update(message_params)
        format.html { redirect_to polymorphic_url([:users, @message.messageable]), notice: "Message was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @messageable = @message.messageable
    @message.destroy!

    respond_to do |format|
      format.html { redirect_to polymorphic_url([:users, @messageable]), status: :see_other, notice: "Message was successfully destroyed." }
    end
  end

  private
    def set_message
      @message = current_user.messages.find(params.expect(:id))
    end

    def message_params
      params.expect(message: [
        :parent_id,
        :messageable_id,
        :messageable_type,
        :status,
        :content,
        :is_pinned
      ])
    end
end
