
import { Controller } from "@hotwired/stimulus"
import SlimSelect from 'slim-select'

// Connects to data-controller="slim"
export default class extends Controller {
  static values = { placeholder: String, addToBody: Boolean }
  connect() {
    let closeOnSelect = this.element.multiple ? false : true
    let addToBody = this.addToBodyValue ? true : false
    new SlimSelect({
      select: this.element,
      addToBody: addToBody,
      closeOnSelect: closeOnSelect,
      allowDeselect: true,
      placeholder: this.placeholderValue
    })
  }
}