import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="context-highlight"
export default class extends Controller {
  static targets = ["menu", "highlight", "notes", "form"];

  // This is called when the controller is connected to the DOM
  // Here, we bind the hideMenu method to this instance and add event listeners
  connect() {
    this.hideMenu = this.hideMenu.bind(this);
    document.addEventListener("click", this.hideMenu);
    // document.addEventListener("scroll", this.hideMenu);
  }

  // This is called when the controller is disconnected from the DOM
  // Here, we remove the click event listener
  disconnect() {
    document.removeEventListener("click", this.hideMenu);
    document.removeEventListener("scroll", this.hideMenu);
  }

  // This method handles opening of the context menu
  // It prevents the default and propagation of the click event,
  // gets the todoId from the clicked element, updates link targets,
  // toggles visibility of menu options, positions the menu and shows it
  open(event) {
    let clickedElement = event.target;
    let rowId = this.getRowId(clickedElement);
    let cellId = this.getCellId(clickedElement);
    let cellHighlight = this.getCellHighlight(clickedElement) || "0";
    let cellNotes = this.getCellNotes(clickedElement);

    if (rowId && cellId) {
      event.preventDefault();
      event.stopPropagation();
      this.formTarget.action = `/schedules/${rowId}/highlights/${cellId}`;
      this.positionMenu(event);
      this.menuTarget.classList.remove("hidden");
      this.highlightTarget.checked = cellHighlight == "1";
      this.notesTarget.value = cellNotes ? cellNotes : "";
      this.toggleFocusBorder(false); // remove focus border from previous cell
      this.cellTarget = clickedElement.closest("td");
      this.linkTarget = clickedElement.closest("[data-note-highlight]");
      console.log("linkTarget", this.linkTarget)
      this.toggleFocusBorder(true);
    }
    else {
      this.hideMenu(clickedElement)
    }
  }

  // This method handles toggling of the highlight option
  // post to server 
  // update local state
  apply(event) {
    event.preventDefault();
    event.stopPropagation();

    // update server
    let url = this.formTarget.action;
    let data = new FormData();
    data.append("highlight", this.highlightTarget.checked ? "1" : "0");
    data.append("notes", this.notesTarget.value);

    fetch(url, {
      method: "PATCH",
      headers: {
        Accept: "text/vnd.turbo-stream.html",
        "X-CSRF-Token": this.csrf_token()
      },
      //  redirect: "manual",
      body: data
    })

    //update local state
    this.cellTarget.dataset.cellHighlight = this.highlightTarget.checked ? "1" : "0";
    this.cellTarget.dataset.cellNotes = this.notesTarget.value;
    if (this.highlightTarget.checked) {
      console.log("highlight applied", this.cellTarget)
      this.cellTarget.classList.add("bg-yellow-200");
      if (this.linkTarget) {
        if (this.cellTarget.dataset.cellNotes === "") {
          this.linkTarget.classList.remove("after:content-['📝']")
          this.linkTarget.classList.remove("after:ml-1")
        }
        else {
          this.linkTarget.classList.add("after:content-['📝']")
          this.linkTarget.classList.add("after:ml-1")
        }
      }
    }
    else {
      console.log("highlight cleared", this.cellTarget)
      this.cellTarget.classList.remove("bg-yellow-200");
      if (this.linkTarget) {
        this.linkTarget.classList.remove("after:content-['📝']")
        this.linkTarget.classList.remove("after:ml-1")
      }
    }

    this.hideMenu(event);
  }

  // This method handle the cancel of the action by user
  // It hides the menu
  cancel(event) {
    event.preventDefault();
    event.stopPropagation();

    this.hideMenu(event);
  }

  // Returns the todoId from the closest 'tr' element of the clickedElement
  getRowId(clickedElement) {
    return clickedElement.closest("tr").dataset.rowId;
  }

  // Returns the todoId from the closest 'td' element of the clickedElement
  getCellId(clickedElement) {
    return clickedElement.closest("td").dataset.cellId;
  }

  //get cell Highlight value 
  getCellHighlight(clickedElement) {
    return clickedElement.closest("td").dataset.cellHighlight;
  }

  //get cell Notes value
  getCellNotes(clickedElement) {
    return clickedElement.closest("td").dataset.cellNotes;
  }

  // Positions the menu based on the click event
  // It gets the dimensions of the menu, calculates the left and top positions
  // using the clampValue method, and sets these values as the left 
  // there is lot of scrolling on screen so the top style properties of the menu set with Scroll Y
  positionMenu(event) {
    let menuDimensions = this.getDimensions(this.menuTarget);
    this.menuTarget.style.left = `${this.clampValue(
      event.clientX,
      window.screen.width,
      menuDimensions.width
    )}px`;
    this.menuTarget.style.top = `${event.clientY + window.scrollY}px`;
  }

  // Returns a clamped value which is used to set an element's position so it fits within the viewport
  clampValue(value, maxValue, elementDimension) {
    let viewportDimension = maxValue - elementDimension;
    return value > viewportDimension ? viewportDimension : value;
  }

  // Returns the dimensions of the provided element
  // It makes the element visible, gets its dimensions and hides it again
  getDimensions(element) {
    let dimensions = {};
    element.classList.remove("hidden");
    dimensions.width = element.offsetWidth;
    dimensions.height = element.offsetHeight;
    element.classList.add("hidden");
    return dimensions;
  }

  toggleFocusBorder(focus) {
    if (this.cellTarget == null) return;

    if (focus) {
      this.cellTarget.classList.add("border-4");
      this.cellTarget.classList.add("border-blue-600");
    }
    else {
      this.cellTarget.classList.remove("border-4");
      this.cellTarget.classList.remove("border-blue-600");
    }
  }

  // Hides the menu when a click event occurs outside the menu or on a link within the menu
  hideMenu(event) {
    if (this.shouldHideMenu(event)) {
      this.menuTarget.classList.add("hidden");
      this.toggleFocusBorder(false);
    }
  }

  // Determines whether the menu should be hidden based on the event target
  // It returns true if the event target is outside the menu,
  // or if it is the menu itself, or if it is a link within the menu
  shouldHideMenu(event) {
    return (
      !this.menuTarget.contains(event.target) ||
      event.target === this.menuTarget ||
      event.target.closest("a") ||
      event.target.closest("button")
    );
  }

  csrf_token() {
    return document.head.querySelector('meta[name="csrf-token"]').getAttribute("content")
  }
}