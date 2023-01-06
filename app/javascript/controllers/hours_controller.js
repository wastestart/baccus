import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "start", "end", "display" ]
  connect() {
    console.log("Hello, Stimulus!", this.element)
  }

  calculateHours(event) {
    // calculate hours - if field is hidden then wont save so calculate in backend
    event.preventDefault()
    let start = this.startTarget.value
    let end = this.endTarget.value
    let display = this.displayTarget
    console.log(start, end, display)

    if( start  &&  end) {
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
      display.value = totalHours + "." + (totalMinutes/60.00).toFixed(2).split(".")[1]
    }


  }
}