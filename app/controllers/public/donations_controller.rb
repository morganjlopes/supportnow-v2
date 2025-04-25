class Public::DonationsController < ApplicationController
  before_action :set_donation, only: %i[ show pay charge edit update destroy confirmation ]

  def show
  end

  def new
    @donation = Donation.new(
      intended_gift_in_dollars: params[:intended_gift_in_dollars].to_i,
      donatable_id: params[:donatable_id],
      donatable_type: params[:donatable_type],
    )

    @donation.build_comment
  end

  def edit
  end

  def pay 
  end

  def create
    @donation = Donation.new(donation_params)
    
    respond_to do |format|
      if @donation.save
        # WIP: Build payment intent (for payment intent within the donation)
        format.html { redirect_to pay_donation_path(@donation), notice: "Donation was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @donation.update(donation_params)
        format.html { redirect_to @donation, notice: "Donation was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def charge
    respond_to do |format|
      if @donation.store_stripe_charge!
        format.html { redirect_to confirmation_donation_path(@donation), notice: "Donation was successfully charged." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def confirmation
  end

  def destroy
  end

  private
    def set_donation
      @donation = Donation.find(params.expect(:id))
    end

    def donation_params
      params.expect(donation: [
        :distribution_id,
        :donatable_id,
        :donatable_type,
        :user_id,
        :user_first_name,
        :user_last_name,
        :user_email,
        :user_comment,
        :source_schedule_id,
        :taskable_id,
        :taskable_type,
        :intended_gift_in_dollars,
        :intended_gift_in_cents,
        :roundup_in_cents,
        :actual_gift_in_cents,
        :net_income_in_cents,
        :currency_code,
        :public_processing_fees_in_cents,
        :actual_processing_fees_in_cents,
        :processing_fees_deducted_in_cents,
        :charged_in_cents,
        :charged_processor_response_json,
        :charged_at,
        :charge_processor_id,
        :payment_method_processor_id,
        :payment_intent_processor_id,
        :balance_transaction_processor_id,
        :payment_intent_processor_json,
        :payment_method_processor_json,
        :balance_transaction_processor_json,
        :deleted_at,
        :terms_accepted_at,
        :refunded_at,
        :refunded_by_id,
        :refunded_in_cents,
        :refund_processor_response_json,
        :refund_processor_id,
        :processor,
        :is_anonymous,
        :has_roundup,
        :dedicated_to_id,
        :uuid,
        :slug, 
        :displayed_roundup_percentage,
        comment_attributes: [
          :id,
          :content
        ]
      ])
    end
end
