module ProjectExecutions
  class DeductStock < ApplicationService
    option :project_execution

    def call
      return Result.success(:skipped) if already_deducted?

      ActiveRecord::Base.transaction do
        project_execution.project_inquiry.inquiry_materials.each do |item|
          StockMovement.create!(
            material: item.material,
            movement_type: "OUT",
            quantity: item.qty,
            reference_type: "ProjectExecution",
            reference_id: project_execution.id,
            date: Date.current
          )
        end
      end

      Result.success
    rescue StandardError => e
      Result.failure(e.message)
    end

    private

    def already_deducted?
      StockMovement.where(reference_type: "ProjectExecution", reference_id: project_execution.id).exists?
    end
  end
end
