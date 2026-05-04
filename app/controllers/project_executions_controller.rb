class ProjectExecutionsController < ApplicationController
  before_action :set_project_execution, only: %i[ show edit update destroy track_progress ]

  # GET /project_executions or /project_executions.json
  def index
    @q = ProjectExecution.ransack(params[:q])
    @pagy, @project_executions = pagy(:offset, @q.result.includes(:project_inquiry).order(created_at: :desc))
  end

  # GET /project_executions/1 or /project_executions/1.json
  def show
  end

  # GET /project_executions/1/track_progress
  def track_progress
    @total_hours = @project_execution.total_estimate_hours
    @completed_hours = @project_execution.completed_estimate_hours
    @remaining_hours = @total_hours - @completed_hours
    @progress_percent = @project_execution.progress || 0

    @work_groups = @project_execution.project_execution_works.includes(:work_type).group_by(&:status)
    ProjectExecutionWork::STATUSES.each { |status| @work_groups[status] ||= [] }
  end

  # GET /project_executions/new
  def new
    @project_execution = ProjectExecution.new
  end

  # GET /project_executions/1/edit
  def edit
  end

  # POST /project_executions or /project_executions.json
  def create
    @project_execution = ProjectExecution.new(project_execution_params)

    respond_to do |format|
      if @project_execution.save
        format.html { redirect_to @project_execution, notice: "Project execution was successfully created." }
        format.json { render :show, status: :created, location: @project_execution }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @project_execution.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /project_executions/1 or /project_executions/1.json
  def update
    respond_to do |format|
      if @project_execution.update(project_execution_params)
        format.html { redirect_to @project_execution, notice: "Project execution was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @project_execution }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @project_execution.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /project_executions/1 or /project_executions/1.json
  def destroy
    @project_execution.destroy!

    respond_to do |format|
      format.html { redirect_to project_executions_path, notice: "Project execution was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project_execution
      @project_execution = ProjectExecution.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_execution_params
      params.require(:project_execution).permit(:project_inquiry_id, :status, :start_date, :end_date)
    end
end
