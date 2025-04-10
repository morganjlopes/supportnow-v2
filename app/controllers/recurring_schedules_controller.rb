class RecurringSchedulesController < ApplicationController
  before_action :set_recurring_schedule, only: %i[ show edit update destroy ]

  # GET /recurring_schedules or /recurring_schedules.json
  def index
    @recurring_schedules = RecurringSchedule.all
  end

  # GET /recurring_schedules/1 or /recurring_schedules/1.json
  def show
  end

  # GET /recurring_schedules/new
  def new
    @recurring_schedule = RecurringSchedule.new
  end

  # GET /recurring_schedules/1/edit
  def edit
  end

  # POST /recurring_schedules or /recurring_schedules.json
  def create
    @recurring_schedule = RecurringSchedule.new(recurring_schedule_params)

    respond_to do |format|
      if @recurring_schedule.save
        format.html { redirect_to @recurring_schedule, notice: "Recurring schedule was successfully created." }
        format.json { render :show, status: :created, location: @recurring_schedule }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @recurring_schedule.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /recurring_schedules/1 or /recurring_schedules/1.json
  def update
    respond_to do |format|
      if @recurring_schedule.update(recurring_schedule_params)
        format.html { redirect_to @recurring_schedule, notice: "Recurring schedule was successfully updated." }
        format.json { render :show, status: :ok, location: @recurring_schedule }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @recurring_schedule.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /recurring_schedules/1 or /recurring_schedules/1.json
  def destroy
    @recurring_schedule.destroy!

    respond_to do |format|
      format.html { redirect_to recurring_schedules_path, status: :see_other, notice: "Recurring schedule was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_recurring_schedule
      @recurring_schedule = RecurringSchedule.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def recurring_schedule_params
      params.expect(recurring_schedule: [ :scheduleable_id, :scheduleable_type, :scheduled_from_id, :scheduled_from_type, :kind, :user_id, :created_by_id, :meta_data, :frequency, :days_of_week, :days_of_month, :date_of_year, :start_at, :end_at, :runs_count, :runs_limit, :last_run_at, :next_run_at, :timezone, :is_active, :uuid, :slug ])
    end
end
