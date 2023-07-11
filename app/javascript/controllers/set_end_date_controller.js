import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ['startDate', 'endDate'];

  connect() {
    this.updateEndDate();
  }

  updateEndDate() {
    const startDateValue = this.startDateTarget.value;

    if (!this.endDateTarget.value) {
      var oldDate = new Date(startDateValue);
      var todayDate = new Date();

      if ((todayDate - oldDate) / (1000 * 3600 * 24 * 365) < 1) {
        this.endDateTarget.value = startDateValue;
      }
    }
  }
}