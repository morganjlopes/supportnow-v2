class PathwayRun < ApplicationRecord
  include EnsureUuid
  extend FriendlyId
  friendly_id :uuid

  belongs_to :pathable, polymorphic: true
  belongs_to :pathway
  belongs_to :user

  has_many :pathway_step_progresses, dependent: :destroy

  attr_accessor :active_pathway_step_progress_id

  accepts_nested_attributes_for :pathable

  audited
  visitable :ahoy_visit

  after_initialize :_ensure_pathway_step_progresses
  before_save    :_ensure_progress_tracked

  def pathway_steps
    pathway.pathway_steps
  end

  def first_pathway_step_progress
    pathway_step_progresses.first
  end

  def current_pathway_step_progress
    pathway_step_progresses.where(completed_at: nil).first
  end

  def duration_in_seconds
    (completed_at - started_at).to_i if completed_at.present? && started_at.present?
  end

  private

  def _ensure_pathway_step_progresses
    return if pathway_step_progresses.count > 0

    started_at = Time.zone.now

    pathway_steps.each_with_index do |step, index|
      pathway_step_progresses.new(
        pathway_step: step,
        position:     step.position,
        started_at:   (started_at if index == 0),
        completed_at: nil
      )
    end
  end

  def _ensure_progress_tracked
    return unless self.active_pathway_step_progress_id.present?

    active_step = pathway_step_progresses.find(active_pathway_step_progress_id)
    
    active_step.update(
      completed_at: Time.zone.now
    )
  end
end
