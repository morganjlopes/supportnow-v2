class Admin::PaymentMethodsController < Admin::BaseController
  before_action :set_payment_method, only: %i[ show edit update destroy ]

  def index
    @payment_methods = PaymentMethod.all
  end

  def show
  end

  def new
    @payment_method = PaymentMethod.new
  end

  def edit
  end

  def create
    @payment_method = PaymentMethod.new(payment_method_params)

    respond_to do |format|
      if @payment_method.save
        format.html { redirect_to [:admin, @payment_method], notice: "Payment method was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @payment_method.update(payment_method_params)
        format.html { redirect_to [:admin, @payment_method], notice: "Payment method was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @payment_method.destroy!

    respond_to do |format|
      format.html { redirect_to admin_payment_methods_path, status: :see_other, notice: "Payment method was successfully destroyed." }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_payment_method
      @payment_method = PaymentMethod.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def payment_method_params
      params.expect(payment_method: [
        :user_id,
        :created_by_id,
        :processor,
        :processor_payment_method_id,
        :processor_customer_id,
        :brand,
        :last4,
        :exp_month,
        :exp_year,
        :is_default,
        :is_active,
        :deleted_at,
        :uuid
      ])
    end
end
