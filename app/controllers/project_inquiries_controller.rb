class ProjectInquiriesController < ApplicationController
  before_action :set_project_inquiry, only: %i[ show edit update destroy change_status pdf ]

  # GET /project_inquiries or /project_inquiries.json
  def index
    @q = ProjectInquiry.ransack(params[:q])
    @pagy, @project_inquiries = pagy(:offset, @q.result.includes(:customer))
  end

  # GET /project_inquiries/1 or /project_inquiries/1.json
  def show
  end

  # GET /project_inquiries/1/pdf
  def pdf
    pdf = ProjectInquiryPdf.new(@project_inquiry, view_context)
    filename = "inquiry-proyek-#{@project_inquiry.id}.pdf"

    send_data pdf.render,
      filename: filename,
      type: "application/pdf",
      disposition: "inline"
  end

  # GET /project_inquiries/new
  def new
    @project_inquiry = ProjectInquiry.new
  end

  # GET /project_inquiries/1/edit
  def edit
  end

  # POST /project_inquiries or /project_inquiries.json
  def create
    @project_inquiry = ProjectInquiry.new(project_inquiry_params)

    respond_to do |format|
      if @project_inquiry.save
        format.html { redirect_to @project_inquiry, notice: "Project inquiry was successfully created." }
        format.json { render :show, status: :created, location: @project_inquiry }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @project_inquiry.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /project_inquiries/1 or /project_inquiries/1.json
  def update
    respond_to do |format|
      if @project_inquiry.update(project_inquiry_params)
        format.html { redirect_to @project_inquiry, notice: "Project inquiry was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @project_inquiry }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @project_inquiry.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH /project_inquiries/1/change_status
  def change_status
    new_status = params[:status]

    unless ProjectInquiry::STATUSES.include?(new_status)
      return redirect_to project_inquiries_path, alert: "Status tidak valid."
    end

    if @project_inquiry.update(status: new_status)
      redirect_to project_inquiries_path, notice: "Status inquiry berhasil diperbarui."
    else
      redirect_to project_inquiries_path, alert: "Gagal memperbarui status inquiry."
    end
  end

  # DELETE /project_inquiries/1 or /project_inquiries/1.json
  def destroy
    @project_inquiry.destroy!

    respond_to do |format|
      format.html { redirect_to project_inquiries_path, notice: "Project inquiry was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_project_inquiry
      @project_inquiry = ProjectInquiry.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def project_inquiry_params
      params.require(:project_inquiry).permit(
        :customer_id, :title, :vin, :margin, :tax,
        inquiry_materials_attributes: [ :id, :material_id, :qty, :price, :_destroy ],
        inquiry_works_attributes: [ :id, :work_type_id, :qty, :price, :estimate_hours, :_destroy ]
      )
    end
end
