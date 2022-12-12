import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    rowId: String
  }

  connect() {
    console.log("rowtoggleconnect",this.rowIdValue)
  }

  toggle() {
    const elem_row = document.getElementById('toggle_'+this.rowIdValue);
    const elem_show_button = document.getElementById('toggle_show_button_'+this.rowIdValue);
    const elem_hide_button = document.getElementById('toggle_hide_button_'+this.rowIdValue);    
    elem_row.classList.toggle('hidden');
    elem_show_button.classList.toggle('hidden');
    elem_hide_button.classList.toggle('hidden');
  }
}