class Admin::RemindersController < Admin::BaseController
  before_action :set_reminder, only: %i[ show edit update destroy ]

  def index
    @reminders        = _process_searchable_params(Reminder.all)
    @pagy, @reminders = pagy(@reminders)
  end

  def show
  end

  def new
    @reminder = Reminder.new
  end

  def edit
  end

  def create
    @reminder = Reminder.new(reminder_params)

    respond_to do |format|
      if @reminder.save
        format.html { redirect_to [:admin, @reminder], notice: "Reminder was successfully created." }
      else
        format.html { render :new, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @reminder.update(reminder_params)
        format.html { redirect_to [:admin, @reminder], notice: "Reminder was successfully updated." }
      else
        format.html { render :edit, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    @reminder.destroy!

    respond_to do |format|
      format.html { redirect_to admin_reminders_path, status: :see_other, notice: "Reminder was successfully destroyed." }
    end
  end

  private
    def set_reminder
      @reminder = Reminder.find(params.expect(:id))
    end

    def reminder_params
      params.expect(reminder: [
        :remindable_id,
        :remindable_type,
        :user_id,
        :name,
        :remind_at,
        :sent_at,
        :completed_at,
        :dismissed_at,
        :snoozed_at,
      ])
    end
end
