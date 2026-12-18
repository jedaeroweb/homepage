import { Controller } from "@hotwired/stimulus"

// 코드 상자의 "복사" 버튼. 성공하면 잠깐 "복사됨"으로 바꾼다.
export default class extends Controller {
  static targets = ["source", "label"]
  static values = { copy: String, copied: String }

  disconnect() {
    clearTimeout(this.timer)
  }

  async copy() {
    try {
      await navigator.clipboard.writeText(this.sourceTarget.textContent)
    } catch {
      // http 접속 등 클립보드를 쓸 수 없으면 직접 복사할 수 있게 코드를 선택해 준다
      window.getSelection().selectAllChildren(this.sourceTarget)
      return
    }
    this.labelTarget.textContent = this.copiedValue
    clearTimeout(this.timer)
    this.timer = setTimeout(() => { this.labelTarget.textContent = this.copyValue }, 1500)
  }
}
