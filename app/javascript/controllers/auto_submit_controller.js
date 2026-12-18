import { Controller } from "@hotwired/stimulus"

// 선택 상자를 바꾸면 폼을 바로 제출한다
export default class extends Controller {
  submit() {
    this.element.requestSubmit()
  }
}
