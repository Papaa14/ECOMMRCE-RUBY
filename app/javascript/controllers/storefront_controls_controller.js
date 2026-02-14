// app/javascript/controllers/storefront_controls_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["searchForm", "searchIcon", "filterMenu"]

  toggleSearch() {
    this.searchFormTarget.classList.toggle("hidden")
    this.searchIconTarget.classList.toggle("hidden") // Hide icon when searching
    
    if (!this.searchFormTarget.classList.contains("hidden")) {
      this.searchFormTarget.querySelector('input').focus()
    }
  }

  toggleFilter() {
    this.filterMenuTarget.classList.toggle("hidden")
  }
}