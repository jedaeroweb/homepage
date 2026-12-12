// data-controller="tooltip" 인 요소에 Bootstrap 툴팁을 붙인다. 내용은 title 속성.
// bootstrap.min.js는 UMD라 window.bootstrap 으로 쓴다 (application.js에서 이미 불러옴).
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    const Tooltip = window.bootstrap && window.bootstrap.Tooltip
    if (Tooltip) this.tooltip = Tooltip.getOrCreateInstance(this.element)
  }

  disconnect() {
    if (this.tooltip) {
      this.tooltip.dispose()
      this.tooltip = null
    }
  }
}
