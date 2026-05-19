import { Controller } from "@hotwired/stimulus"

export default class extends Controller {

  static targets = [
    "category",
    "type"
  ]

  connect() {
    this.updateTypes()
  }

  updateTypes() {

    const mappings = JSON.parse(
      this.categoryTarget.dataset.mappings
    )

    const selectedCategory =
      this.categoryTarget.value

    const typeSelect =
      this.typeTarget

    typeSelect.innerHTML = ""

    const placeholder =
      document.createElement("option")

    placeholder.text = "Select Type"
    placeholder.value = ""

    typeSelect.appendChild(placeholder)

    if (mappings[selectedCategory]) {

      mappings[selectedCategory].forEach((type) => {

        const option =
          document.createElement("option")

        option.value = type
        option.text = type

        typeSelect.appendChild(option)

      })

    }

  }

}