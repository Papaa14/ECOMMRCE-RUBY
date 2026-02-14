import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["button"]
  connect() {
    this.applyTheme()
  }

toggle() {
  const htmlElement = document.documentElement;
  if (htmlElement.classList.contains('dark')) {
    htmlElement.classList.remove('dark');
    localStorage.setItem('theme', 'light');
  } else {
    htmlElement.classList.add('dark');
    localStorage.setItem('theme', 'dark');
  }
}

  applyTheme() {
    if (localStorage.getItem('theme') === 'dark' || 
        (!('theme' in localStorage) && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
      document.documentElement.classList.add('dark')
    } else {
      document.documentElement.classList.remove('dark')
    }
  }
  addToggleEventListener() {
    const toggleButton = document.querySelector('.toggle-button')
    if (toggleButton) {
      toggleButton.addEventListener('click', this.toggle.bind(this))
    }
  }
}