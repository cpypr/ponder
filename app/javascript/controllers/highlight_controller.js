import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static classes = ["active"]
  static values = { count: Number } // We houden de count bij als waarde

  connect() {
    // We slaan de initiële waarde op zonder te animeren
    this.previousValue = this.countValue
  }

  countValueChanged(newValue, oldValue) {
    // Alleen animeren als:
    // 1. Er een 'oldValue' is (dus niet bij de eerste keer laden)
    // 2. Het nieuwe getal groter is dan het oude (alleen bij liken, niet bij unliken)
    if (oldValue !== undefined && newValue > oldValue) {
      this.animate()
    }
  }

  animate() {
    this.element.classList.remove(this.activeClass)
    void this.element.offsetWidth // Forceer browser reflow
    this.element.classList.add(this.activeClass)

    setTimeout(() => {
      this.element.classList.remove(this.activeClass)
    }, 1500)
  }
}