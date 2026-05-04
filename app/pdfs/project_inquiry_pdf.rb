require "prawn"
require "prawn/table"

class ProjectInquiryPdf < Prawn::Document
  def initialize(project_inquiry, view)
    super(page_size: "A4", margin: 40)
    @project_inquiry = project_inquiry
    @view = view

    header
    summary
    materials_table
    works_table
    totals
    footer
  end

  private

  def header
    text "INQUIRY PROYEK", size: 18, style: :bold
    move_down 6
    text "Nomor: #{format_number(@project_inquiry.id)}", size: 10
    text "Tanggal: #{format_date(@project_inquiry.created_at)}", size: 10
    move_down 10
  end

  def summary
    data = [
      [ "Judul Proyek", safe_text(@project_inquiry.title) ],
      [ "Pelanggan", safe_text(@project_inquiry.customer&.name) ],
      [ "Status", safe_text(@project_inquiry.status) ]
    ]

    table(data, cell_style: { borders: [], padding: [ 2, 0, 2, 0 ] }) do
      column(0).font_style = :bold
      column(0).width = 120
    end

    move_down 12
  end

  def materials_table
    text "Material", size: 12, style: :bold
    move_down 4

    rows = @project_inquiry.inquiry_materials.map do |item|
      unit_price = apply_margin(item.price)
      total_price = (item.qty || 0) * unit_price
      [
        safe_text(item.material&.name),
        format_decimal(item.qty),
        format_currency(unit_price),
        format_currency(total_price)
      ]
    end

    rows = [ [ "Material", "Qty", "Harga Satuan", "Total" ] ] + rows
    table(rows, header: true, width: bounds.width) do
      row(0).font_style = :bold
      self.row_colors = [ "F7F7F7", "FFFFFF" ]
      self.cell_style = { size: 9, padding: [ 6, 4, 6, 4 ] }
      columns(1..3).align = :right
    end

    move_down 12
  end

  def works_table
    text "Pekerjaan", size: 12, style: :bold
    move_down 4

    rows = @project_inquiry.inquiry_works.map do |work|
      unit_price = apply_margin(work.price)
      total = (work.qty || 0) * unit_price
      [
        safe_text(work.work_type&.name),
        format_decimal(work.qty),
        format_currency(unit_price),
        format_currency(total)
      ]
    end

    rows = [ [ "Jenis Pekerjaan", "Qty", "Harga Satuan", "Total" ] ] + rows
    table(rows, header: true, width: bounds.width) do
      row(0).font_style = :bold
      self.row_colors = [ "F7F7F7", "FFFFFF" ]
      self.cell_style = { size: 9, padding: [ 6, 4, 6, 4 ] }
      columns(1..3).align = :right
    end

    move_down 12
  end

  def totals
    subtotal = adjusted_material_total + adjusted_work_total
    tax_amount = subtotal * ((@project_inquiry.tax || 0) / 100.0)

    data = [
      [ "Total Material", format_currency(adjusted_material_total) ],
      [ "Total Pekerjaan", format_currency(adjusted_work_total) ],
      [ "Pajak (#{format_decimal(@project_inquiry.tax)}%)", format_currency(tax_amount) ],
      [ "Grand Total", format_currency(subtotal + tax_amount) ]
    ]

    table(data, position: :right, cell_style: { borders: [], padding: [ 2, 0, 2, 0 ] }) do
      column(0).font_style = :bold
      column(0).width = 160
      column(1).align = :right
      row(-1).font_style = :bold
    end

    move_down 10
  end

  def footer
    stroke_horizontal_rule
    move_down 6
    text "Dokumen ini dibuat secara otomatis oleh sistem.", size: 8, align: :center
  end

  def format_currency(value)
    @view.number_to_currency(value || 0, unit: "Rp ", delimiter: ".", precision: 0)
  end

  def apply_margin(value)
    value.to_f * margin_rate
  end

  def margin_rate
    1 + ((@project_inquiry.margin || 0) / 100.0)
  end

  def adjusted_material_total
    @project_inquiry.total_material_cost.to_f * margin_rate
  end

  def adjusted_work_total
    @project_inquiry.total_work_cost.to_f * margin_rate
  end

  def format_decimal(value)
    return "0" if value.nil?

    value.to_f % 1 == 0 ? value.to_i.to_s : value.to_f.round(2).to_s
  end

  def format_date(value)
    value&.strftime("%d-%m-%Y") || "-"
  end

  def format_number(value)
    value.to_s.rjust(6, "0")
  end

  def safe_text(value)
    value.present? ? value.to_s : "-"
  end
end
