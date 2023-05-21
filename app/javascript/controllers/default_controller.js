import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "select", "field" ]

  connect() {

  }

  change() {
    const selectedOption = this.selectTarget.options[this.selectTarget.selectedIndex]

    if (selectedOption.dataset.default) {
      this.fieldTarget.value = selectedOption.dataset.default
    }
  }
}
