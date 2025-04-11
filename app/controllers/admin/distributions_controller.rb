class Admin::DistributionsController < Admin::BaseController
  before_action :set_distribution, only: %i[ show edit update destroy ]

  def index
    @distributions = Distribution.all
  end

  def show
  end

  def new
    @distribution = Distribution.new
  end

  def edit
  end

  def create
    @distribution = Distribution.new(distribution_params)

    respond_to do |format|
      if @distribution.save
        format.html { redirect_to [:admin, @distribution], notice: "Distribution was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @distribution.update(distribution_params)
        format.html { redirect_to [:admin, @distribution], notice: "Distribution was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @distribution.destroy!

    respond_to do |format|
      format.html { redirect_to admin_distributions_path, status: :see_other, notice: "Distribution was successfully destroyed." }
    end
  end

  private
    def set_distribution
      @distribution = Distribution.find(params.expect(:id))
    end

    def distribution_params
      params.expect(distribution: [
        :created_by_id,
        :transfer_requested_by_id,
        :transfer_requested_at,
        :transferred_at,
        :transferred_by_id,
        :transferred_to_id,
        :transferred_in_cents,
        :transferred_processor_id,
        :transferred_response_json,
        :paid_out_at,
        :paid_out_by_id,
        :paid_out_in_cents,
        :paid_out_processor_id,
        :paid_out_response_json,
        :paid_out_notes,
        :currency_code,
        :uuid,
        :slug,
        :include_unsettled_donations,
        :waive_unsettled_donations_fee,
        :waive_additional_transfer_fee,
        :unsettled_donations_fee_in_cents,
        :additional_transfer_fee_in_cents,
        :total_fee_in_cents
      ])
    end
end
