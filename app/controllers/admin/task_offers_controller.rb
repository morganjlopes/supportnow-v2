class Admin::TaskOffersController < Admin::BaseController
  add_breadcrumb "Task Offers", :admin_task_offers_path
  before_action :set_task_offer, only: %i[ show edit update destroy ]

  def index
    @task_offers        = _process_searchable_params(TaskOffer.all)
    @pagy, @task_offers = pagy(@task_offers)
  end

  def show
  end

  def new
    @task_offer = TaskOffer.new
    add_breadcrumb "New", new_admin_task_offer_path
  end

  def edit
    add_breadcrumb "Edit", edit_admin_task_offer_path(@task_offer)
  end

  def create
    @task_offer = TaskOffer.new(task_offer_params)

    respond_to do |format|
      if @task_offer.save
        format.html { redirect_to [:admin, @task_offer], notice: "Task offer was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @task_offer.update(task_offer_params)
        format.html { redirect_to [:admin, @task_offer], notice: "Task offer was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @task_offer.destroy!

    respond_to do |format|
      format.html { redirect_to task_offers_path, status: :see_other, notice: "Task offer was successfully destroyed." }
    end
  end

  private
    def set_task_offer
      @task_offer = TaskOffer.find(params.expect(:id))
      add_breadcrumb @task_offer.name, [:admin, @task_offer]
    end

    def task_offer_params
      params.expect(task_offer: [
        :offerable_id,
        :offerable_type,
        :user_id,
        :task_id,
        :task_type_id,
        :accepted_by_id,
        :name,
        :description,
        :status,
        :available_days,
        :available_times,
        :available_dates,
        :accepted_at,
        :rejected_at,
        :slug,
      ])
    end
end
