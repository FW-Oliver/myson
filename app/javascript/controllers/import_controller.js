import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["file", "submit"]

  toggle() {
    this.submitTarget.disabled = this.fileTarget.files.length === 0
  }
}