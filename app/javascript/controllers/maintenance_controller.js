import { Controller } from "@hotwired/stimulus"
import SlimSelect from 'slim-select'

export default class extends Controller {
  static targets = [ "offroad", "domestic", "commercial", "driver", "helper" ]
  static values = {
    offroad: Array,
    domestic: Array,
    commercial: Array,
    driver: Array,
    helper: Array
  }
  connect() {
    console.log("Connected to Maintenance Controller!", this.element)
  }

  copy(event) {
    // calculate hours - if field is hidden then wont save so calculate in backend
    event.preventDefault()
    const offRoadWithCopied = this.getNewSelectedValues(this.offroadTarget.slim.data.data, this.offroadValue)
    this.offroadTarget.slim.setSelected(offRoadWithCopied)
    const commercialWithCopied = this.getNewSelectedValues(this.commercialTarget.slim.data.data, this.commercialValue)
    this.commercialTarget.slim.setSelected(commercialWithCopied)
    const domesticWithCopied = this.getNewSelectedValues(this.domesticTarget.slim.data.data, this.domesticValue)
    this.domesticTarget.slim.setSelected(domesticWithCopied)
    const driverWithCopied = this.getNewSelectedValues(this.driverTarget.slim.data.data, this.driverValue)
    this.driverTarget.slim.setSelected(driverWithCopied)   
    const helperWithCopied = this.getNewSelectedValues(this.helperTarget.slim.data.data, this.helperValue)
    this.helperTarget.slim.setSelected(helperWithCopied)                        
  }

  getNewSelectedValues(data, values) {
    const options = Array.from(data);
    var optionsSelected = options.filter((element) => element.selected === true);
    var selectedIds = optionsSelected.map((element) => parseInt(element.value));
    return values.concat(selectedIds)
  }
}