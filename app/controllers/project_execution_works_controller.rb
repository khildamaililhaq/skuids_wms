class ProjectExecutionWorksController < ApplicationController
  before_action :set_project_execution_work, only: :update

  def update
    if @project_execution_work.update(project_execution_work_params)
      redirect_back fallback_location: track_progress_project_execution_path(@project_execution_work.project_execution), notice: "Status pekerjaan diperbarui."
    else
      redirect_back fallback_location: track_progress_project_execution_path(@project_execution_work.project_execution), alert: "Gagal memperbarui status pekerjaan."
    end
  end

  private

  def set_project_execution_work
    @project_execution_work = ProjectExecutionWork.find(params.expect(:id))
  end

  def project_execution_work_params
    params.require(:project_execution_work).permit(:status)
  end
end
