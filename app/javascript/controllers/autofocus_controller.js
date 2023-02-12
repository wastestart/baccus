import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    connect(){
      this.element.focus()
      console.log(this.element)
    }
}