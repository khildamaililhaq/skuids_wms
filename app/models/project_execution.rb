class ProjectExecution < ApplicationRecord
  belongs_to :project_inquiry
  has_many :project_execution_works, dependent: :destroy

  def self.ransackable_attributes(auth_object = nil)
    [ "created_at", "end_date", "id", "progress", "project_inquiry_id", "start_date", "status", "updated_at" ]
  end

  def self.ransackable_associations(auth_object = nil)
    [ "project_inquiry" ]
  end

  STATUSES = [ "Persiapan", "Dalam Proses", "Selesai", "Batal" ].freeze
  validates :status, inclusion: { in: STATUSES }

  after_update :process_stock_deduction, if: :should_deduct_stock?
  after_create :seed_execution_works

  def total_estimate_hours
    project_execution_works.sum(:estimate_hours)
  end

  def completed_estimate_hours
    project_execution_works.where(status: "done").sum(:estimate_hours)
  end

  def recalculate_progress!
    total = total_estimate_hours.to_f
    completed = completed_estimate_hours.to_f
    percent = total.positive? ? ((completed / total) * 100).round : 0

    update_column(:progress, percent)
  end

  private

  def should_deduct_stock?
    # Deduct stock if status moves to 'Dalam Proses' or 'Selesai'
    # and no stock deduction has been recorded yet for this execution.
    [ "Dalam Proses", "Selesai" ].include?(status) && !stock_deducted?
  end

  def stock_deducted?
    StockMovement.where(reference_type: "ProjectExecution", reference_id: id).exists?
  end

  def process_stock_deduction
    result = ProjectExecutions::DeductStock.call(project_execution: self)
    raise StandardError, result.error if result.failure?
  end

  def seed_execution_works
    project_inquiry.inquiry_works.each do |work|
      project_execution_works.create!(
        work_type: work.work_type,
        estimate_hours: work.estimate_hours,
        status: "todo"
      )
    end

    recalculate_progress!
  end
end
