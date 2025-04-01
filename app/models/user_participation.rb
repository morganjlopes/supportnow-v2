class UserParticipation < ApplicationRecord
  audited

  belongs_to :user
  belongs_to :participatable, polymorphic: true

  enum :role, {
    member: 0,
    manager: 1,
    owner: 2,
  }

  enum :status, {
    requested: 0,
    invited:   1,
    accepted:  2,
    rejected:  3,
    removed:   4,
    blocked:   5,
  }
  
  scope :allowed,        -> { where(status: :accepted) }
  scope :pending,        -> { where(status: [:requested, :invited]) }
  scope :prohibited,     -> { where(status: [:blocked, :removed, :rejected]) }
  scope :members,        -> { where(role: :member) }
  scope :managers,       -> { where(role: :manager) }
  scope :owners,         -> { where(role: :owner) }

  def reject!(rejected_by)
    Audited.audit_class.as_user(rejected_by) { update(status: :rejected) }
  end

  def accept!(accepted_by)
    Audited.audit_class.as_user(accepted_by) { update(status: :accepted) }
  end

  def remove!(removed_by)
    Audited.audit_class.as_user(removed_by) { update(status: :removed) }
  end

  def block!(blocked_by)
    Audited.audit_class.as_user(blocked_by) { update(status: :blocked) }
  end
end
