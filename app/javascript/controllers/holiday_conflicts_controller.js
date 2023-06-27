import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "conflict", "start", "end", "employee", "startHalf", "endHalf"]
  static values = { employee: Number }

  connect() {
    this.refreshConflicts()
  }

  refreshConflicts() {
    console.log("refreshing conflicts")
    let start = this.startTarget.value
    let end = this.endTarget.value
    let startHalf = this.startHalfTarget.checked
    let endHalf = this.endHalfTarget.checked
    let employeeId = this.employeeValue

    if (employeeId === null || employeeId === undefined || employeeId === 0) {
      employeeId = this.employeeTarget.value
    }

    if (start && end && employeeId) {
      fetch(`/holiday_conflicts?employee_id=${employeeId}&start=${start}&end=${end}&start_half_day=${startHalf}&end_half_day=${endHalf}`) 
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