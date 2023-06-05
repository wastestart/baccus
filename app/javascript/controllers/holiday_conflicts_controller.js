import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "conflict", "start", "end"]
  static values = { employee: Number }

  connect() {
    console.log("Hello, holiday conflicts!", this.employeeValue)
  }

  refreshConflicts() {
    console.log("refreshing conflicts")
    let start = this.startTarget.value
    let end = this.endTarget.value
    let employeeId = this.employeeValue

    if (start && end) {
      fetch(`/holiday_conflicts?employee_id=${employeeId}&start=${start}&end=${end}`) 
      .then(response => response.text())
      .then(data => {
        this.conflictTarget.innerHTML = data;
      })
      .catch(error => {
        console.error('Error:', error);
      });
      console.log("proceeding with refresh")
    }
  }

}