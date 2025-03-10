
import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="autosave"
export default class extends Controller {
  static values = {
    src: String,
    interval: 2000
  }

  connect() {
    this.interval = setInterval(() => {
      if (this.element.src) {
        this.element.reload()
        // console.log("refreshing", new Date().toISOString())
      }
      else {
        this.element.setAttribute('src', this.srcValue)
      }
    }, this.intervalValue)
  }

  disconnect() {
    clearInterval(this.interval)
  }
}