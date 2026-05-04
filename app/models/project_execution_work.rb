class ProjectExecutionWork < ApplicationRecord
  belongs_to :project_execution
  belongs_to :work_type

  STATUSES = %w[todo in_progress done].freeze
  validates :status, inclusion: { in: STATUSES }

  before_validation :set_default_estimate_hours, on: :create
  after_commit :refresh_execution_progress, on: %i[create update destroy]

  private

  def set_default_estimate_hours
    self.estimate_hours ||= work_type&.estimate_hours
  end

  def refresh_execution_progress
    project_execution.recalculate_progress!
  end
end
