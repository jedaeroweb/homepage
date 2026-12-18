// 카드 목록을 화면 폭에 맞는 장수(1/2/3)씩 묶어 Bootstrap carousel 로 넘긴다.
// 장수 기준은 front.scss 의 .card-carousel-list 와 같아야 한다.
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["carousel", "list", "item", "nav", "count"]

  connect() {
    this.items = [...this.itemTargets]
    this.queries = ["(min-width: 576px)", "(min-width: 992px)"].map((query) => window.matchMedia(query))
    this.layout = () => this.build()
    this.slid = (event) => this.showCount(event.to)
    this.queries.forEach((query) => query.addEventListener("change", this.layout))
    this.carouselTarget.addEventListener("slide.bs.carousel", this.slid)
    this.build()
  }

  // Turbo 가 저장해 둔 화면에서 다시 열려도 처음 상태에서 시작하도록 되돌린다
  disconnect() {
    this.queries.forEach((query) => query.removeEventListener("change", this.layout))
    this.carouselTarget.removeEventListener("slide.bs.carousel", this.slid)
    this.disposeCarousel()
    this.listTarget.classList.remove("carousel-inner")
    this.listTarget.replaceChildren(...this.items)
  }

  build() {
    this.disposeCarousel()
    const perPage = 1 + this.queries.filter((query) => query.matches).length
    const first = this.perPage ? this.page * this.perPage : 0
    const pages = []
    for (let i = 0; i < this.items.length; i += perPage) {
      const page = document.createElement("div")
      page.className = "carousel-item"
      page.append(...this.items.slice(i, i + perPage))
      pages.push(page)
    }
    this.perPage = perPage
    this.pageCount = pages.length
    const current = Math.floor(first / perPage)
    pages[current].classList.add("active")
    this.listTarget.classList.add("carousel-inner")
    this.listTarget.replaceChildren(...pages)
    this.navTarget.hidden = pages.length < 2
    this.showCount(current)
  }

  disposeCarousel() {
    window.bootstrap?.Carousel.getInstance(this.carouselTarget)?.dispose()
  }

  showCount(page) {
    this.page = page
    this.countTarget.textContent = `${page + 1} / ${this.pageCount}`
  }
}
