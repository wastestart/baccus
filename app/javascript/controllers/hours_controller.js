import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["start", "end", "break", "display"]
  connect() {
    console.log("Connected to Hours Controller!", this.element)
  }

  calculateHours(event) {
    // calculate hours - if field is hidden then wont save so calculate in backend
    event.preventDefault()
    let start = this.startTarget.value
    let end = this.endTarget.value
    let breakTime = this.breakTarget.value
    let display = this.displayTarget

    if (start && end) {
      let startHour = start.split(":")[0]
      let startMinute = start.split(":")[1]
      let endHour = end.split(":")[0]
      let endMinute = end.split(":")[1]
      let totalHours = endHour - startHour
      let totalMinutes = endMinute - startMinute
      if (totalMinutes < 0) {
        totalHours -= 1
        totalMinutes += 60
      }
      if (totalHours < 0) {
        totalHours += 24
      }
      if (breakTime) {
        let actualMinutes = (totalHours * 60) + totalMinutes - breakTime
        totalHours = Math.floor(actualMinutes / 60);
        totalMinutes = actualMinutes % 60;
      }

      display.value = totalHours + "." + (totalMinutes / 60.00).toFixed(2).split(".")[1]
    }


  }
}