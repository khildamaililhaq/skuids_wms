import { Controller } from "@hotwired/stimulus"
import * as TomSelectModule from "tom-select"

export default class extends Controller {
  static values = {
    placeholder: String
  }

  connect() {
    const TomSelect = TomSelectModule.default || TomSelectModule.TomSelect || TomSelectModule
    if (typeof TomSelect !== "function") return

    this.tomSelect = new TomSelect(this.element, {
      create: false,
      allowEmptyOption: true,
      placeholder: this.placeholderValue || "Cari...",
      sortField: { field: "text", direction: "asc" }
    })
  }

  disconnect() {
    if (this.tomSelect) {
      this.tomSelect.destroy()
      this.tomSelect = null
    }
  }
}
