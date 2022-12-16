import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "start", "end", "hours", "display" ]
  connect() {
    console.log("Hello, Stimulus!", this.element)
  }

  calculateHours(event) {
    console.log("calculate hours")
    event.preventDefault()
    let start = this.startTarget.value
    let end = this.endTarget.value
    let hours = this.hoursTarget
    let display = this.displayTarget
    console.log(start, end, hours)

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
      hours.value = totalHours + "." + (totalMinutes/60.00).toFixed(2).split(".")[1]
      display.value = hours.value
    }


  }
}