import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ['startDate', 'endDate'];

  connect() {
    console.log("set end date controller connected")
    this.updateEndDate();
  }

  updateEndDate() {
    console.log("set end date controller updating end date")
    const startDateValue = this.startDateTarget.value;

    if (!this.endDateTarget.value) {
      this.endDateTarget.value = startDateValue;
    }
  }
}