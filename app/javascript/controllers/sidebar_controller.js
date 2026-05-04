import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.applyCompact(this.storedCompact())
  }

  toggle() {
    const next = this.element.dataset.compact !== "true"
    this.applyCompact(next)
  }

  storedCompact() {
    return this.readStorage() === "true"
  }

  applyCompact(isCompact) {
    const value = isCompact ? "true" : "false"
    this.element.dataset.compact = value
    this.writeStorage(value)
    this.updateToggle(isCompact, value)
  }

  storageKey() {
    return "sidebar-compact"
  }

  readStorage() {
    try {
      return window.localStorage.getItem(this.storageKey())
    } catch (error) {
      return null
    }
  }

  writeStorage(value) {
    try {
      window.localStorage.setItem(this.storageKey(), value)
    } catch (error) {
      return null
    }
  }

  updateToggle(isCompact, value) {
    const toggle = this.element.querySelector("[data-sidebar-toggle]")
    if (!toggle) {
      return
    }

    toggle.setAttribute("aria-pressed", value)
    toggle.setAttribute(
      "aria-label",
      isCompact ? "Aktifkan mode penuh" : "Aktifkan mode ringkas"
    )

    const label = toggle.querySelector("[data-sidebar-toggle-label]")
    if (label) {
      label.textContent = isCompact ? "Mode Penuh" : "Mode Ringkas"
    }
  }
}
