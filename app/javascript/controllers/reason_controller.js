import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "amountField" ]

  change(event) {
    let reason_id = event.target.selectedOptions[0].value
    let amountField = this.amountFieldTarget

    const fetchPromise = fetch(`/adjustment_reasons/${reason_id}.json`);

    fetchPromise.then((response) => {
      const jsonPromise = response.json();
      jsonPromise.then((data) => {
        amountField.value = data.amount
      });
    });
  }
}
