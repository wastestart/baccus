
import { Controller } from "@hotwired/stimulus"
import SlimSelect from 'slim-select'

// Connects to data-controller="slim"
export default class extends Controller {
  static values = { placeholder: String }
  connect() {
    console.log("Slim Connected", this.placeholderValue)
    console.log("Slim Connected2", this.element.multiple)
    let closeOnSelect = this.element.multiple ? false : true
    new SlimSelect({
      select: this.element,
      closeOnSelect: closeOnSelect,
      allowDeselect: true,
      placeholder: this.placeholderValue
    })
  }
}