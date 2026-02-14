import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container", "backdrop"]

  toggle() {
    this.containerTarget.classList.toggle("-translate-x-full")
    this.backdropTarget.classList.toggle("hidden")
  }
}