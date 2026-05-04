class SidebarComponent < ViewComponent::Base
  MenuItem = Struct.new(:label, :path, :exact, :data, keyword_init: true)
  MenuSection = Struct.new(:title, :items, keyword_init: true)

  PRIMARY_LINKS = [
    MenuItem.new(label: "Beranda", path: :root_path, exact: true)
  ].freeze

  MENU_SECTIONS = [
    MenuSection.new(
      title: "Data Master",
      items: [
        MenuItem.new(label: "Material", path: :materials_path),
        MenuItem.new(label: "Pemasok", path: :suppliers_path),
        MenuItem.new(label: "Jenis Pekerjaan", path: :work_types_path),
        MenuItem.new(label: "Pelanggan", path: :customers_path)
      ]
    ),
    MenuSection.new(
      title: "Proses",
      items: [
        MenuItem.new(label: "Inquiry Proyek", path: :project_inquiries_path),
        MenuItem.new(label: "Eksekusi Proyek", path: :project_executions_path)
      ]
    ),
    MenuSection.new(
      title: "Gudang",
      items: [
        MenuItem.new(label: "Pergerakan Stok", path: :stock_movements_path),
        MenuItem.new(label: "Purchase Order", path: :purchase_orders_path)
      ]
    ),
    MenuSection.new(
      title: "Keuangan",
      items: [
        MenuItem.new(label: "Invoice", path: :invoices_path),
        MenuItem.new(label: "Transaksi Keuangan", path: :transactions_path)
      ]
    )
  ].freeze

  FOOTER_LINKS = [
    MenuItem.new(
      label: "Keluar",
      path: :destroy_user_session_path,
      data: { turbo_method: :delete }
    )
  ].freeze

  def primary_links
    @primary_links ||= resolve_links(PRIMARY_LINKS)
  end

  def menu_sections
    @menu_sections ||= MENU_SECTIONS.map { |section| resolve_section(section) }
  end

  def footer_links
    return [] unless helpers.current_user

    resolve_links(FOOTER_LINKS)
  end

  def link_options(item, type: :primary, extra_class: nil)
    options = {
      class: link_classes(item, type: type, extra: extra_class),
      aria: { current: (active_item?(item) ? "page" : nil) }
    }
    options[:data] = item.data if item.data.any?
    options
  end

  def link_classes(item, type: :primary, extra: nil)
    classes = [ "sidebar-link" ]
    classes << "sidebar-link--sub" if type == :sub
    classes << "is-active" if active_item?(item)
    classes << extra if extra
    classes.join(" ")
  end

  def active_item?(item)
    return false if item.path.nil?

    current_path = helpers.request.path
    return current_path == item.path if item.exact

    current_path == item.path || current_path.start_with?("#{item.path}/")
  end

  def section_active?(section)
    section.items.any? { |item| active_item?(item) }
  end

  private

  def resolve_links(items)
    items.map { |item| resolve_item(item) }
  end

  def resolve_section(section)
    MenuSection.new(
      title: section.title,
      items: resolve_links(section.items)
    )
  end

  def resolve_item(item)
    MenuItem.new(
      label: item.label,
      path: resolve_path(item.path),
      exact: item.exact,
      data: item.data || {}
    )
  end

  def resolve_path(path)
    return path unless path.is_a?(Symbol)

    helpers.public_send(path)
  end
end
