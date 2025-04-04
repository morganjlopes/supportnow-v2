class PathwayStepProgress < ApplicationRecord
  belongs_to :pathway_run
  belongs_to :pathway_step

  default_scope { order(:position) }

  def complete!
    update!(completed_at: 0.minutes.ago)
  end
end
