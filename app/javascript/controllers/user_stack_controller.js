import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["card"]

  connect() {
    this.currentIndex = 0
    this.updateStack()
  }

  next() {
    this.currentIndex = (this.currentIndex + 1) % this.cardTargets.length
    this.updateStack()
  }

  prev() {
    this.currentIndex = (this.currentIndex - 1 + this.cardTargets.length) % this.cardTargets.length
    this.updateStack()
  }

  updateStack() {
    this.cardTargets.forEach((card, index) => {
      // Logic: The "currentIndex" is the front card. 
      // Others wrap around and appear behind.
      const position = (index - this.currentIndex + this.cardTargets.length) % this.cardTargets.length
      
      if (position === 0) {
        // Front Card
        card.style.transform = "translateX(0) scale(1)"
        card.style.opacity = "1"
        card.style.zIndex = "30"
        card.style.visibility = "visible"
      } else if (position === 1) {
        // Second Card (Visible peek)
        card.style.transform = "translateX(25px) scale(0.92)"
        card.style.opacity = "0.6"
        card.style.zIndex = "20"
        card.style.visibility = "visible"
      } else if (position === 2) {
        // Third Card (Deep peek)
        card.style.transform = "translateX(45px) scale(0.85)"
        card.style.opacity = "0.3"
        card.style.zIndex = "10"
        card.style.visibility = "visible"
      } else {
        // Hidden cards
        card.style.transform = "translateX(60px) scale(0.8)"
        card.style.opacity = "0"
        card.style.zIndex = "0"
        card.style.visibility = "hidden"
      }
    })
  }
}