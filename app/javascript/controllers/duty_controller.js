import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "button", "start", "end" ]
  static outlets = [ "nested-form" ]
  static values = {
    typeId: Number,
    count: Number,
  }

  connect() {
    this.setAdjustmentControls(this.typeIdValue)
  }

  change(event) {
    this.setAdjustmentControls(event.target.selectedOptions[0].value)
  }

  create(event) {
    event.preventDefault();

    this.createAbsenceRecords(new Date(this.startTarget.value), new Date(this.endTarget.value)) 

    this.setAdjustmentControls(0)
  }

  createAbsenceRecords(startDate, endDate) {
    let currentDate = endDate;
  
    if (currentDate >= startDate) {
      let dayOfWeek = currentDate.getDay();
  
      // Check if day is a weekday (Monday-Friday)
      if (dayOfWeek >= 1 && dayOfWeek <= 5) {
        var uniqueId = new Date().getTime()
        var content = this.nestedFormOutlet.templateTarget.innerHTML.replace(/NEW_RECORD/g, uniqueId)
        this.nestedFormOutlet.insert_content_html(content)

        // Set date, reason and amount
        var dateElement = document.getElementById("planned_absence_adjustments_attributes_NEW_RECORD_date".replace(/NEW_RECORD/g, uniqueId));
        dateElement.value = currentDate.toISOString().slice(0,10);
        var reasonElement = document.getElementById("planned_absence_adjustments_attributes_NEW_RECORD_adjustment_reason_id".replace(/NEW_RECORD/g, uniqueId));
        reasonElement.value = this.default_adjustment_reason_id;
        var amountElement = document.getElementById("planned_absence_adjustments_attributes_NEW_RECORD_amount".replace(/NEW_RECORD/g, uniqueId));
        amountElement.value = this.amount;

        this.countValue++;
      }
  
      // Move to next day
      currentDate.setDate(currentDate.getDate() - 1);
  
      // Pause for 2 milliseconds before next iteration
      setTimeout(() => this.createAbsenceRecords(startDate, currentDate), 2);
    }
  }

  setAdjustmentControls(duty_type_id) {
    if (duty_type_id === null || duty_type_id === undefined || duty_type_id === "" || duty_type_id === 0 || this.countValue > 0) {
      this.buttonTarget.classList.add("hidden");
      return; // exit function if no duty_type_id
    }
    
    const fetchPromise = fetch(`/duty_types/${duty_type_id}.json`);

    fetchPromise.then((response) => {
      const jsonPromise = response.json();
      jsonPromise.then((data) => {
        this.default_adjustment_reason_id = data.default_adjustment_reason_id
        if (this.default_adjustment_reason_id === null || this.default_adjustment_reason_id === undefined)
        {
          this.buttonTarget.classList.add("hidden")
          this.amount = nil
        }
        else
        { 
          this.buttonTarget.classList.remove("hidden")
          this.amount = data.default_adjustment_reason.amount
        }        
      });
    });
  }
}
