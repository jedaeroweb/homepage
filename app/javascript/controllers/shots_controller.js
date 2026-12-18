// 프로그램 스크린샷을 누르면 PhotoSwipe 로 원본을 보여준다. PhotoSwipe 는 처음 누를 때만 내려받는다.
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["shot"]
  static values = { labels: Object }

  disconnect() {
    this.viewer?.destroy()
  }

  async open(event) {
    // 새 탭으로 열기(Ctrl, Cmd, Shift 클릭)는 브라우저에 맡긴다
    if (event.ctrlKey || event.metaKey || event.shiftKey) return
    event.preventDefault()
    if (this.opening || this.viewer) return
    this.opening = true
    const shot = event.currentTarget
    const shots = this.shotTargets
    const theme = document.documentElement.getAttribute("data-bs-theme") === "dark" ? "dark" : "light"
    try {
      const [{ default: PhotoSwipe }, ...images] = await Promise.all([
        import("photoswipe"),
        ...shots.map((item) => this.imageFor(item, theme))
      ])
      if (!this.element.isConnected) return
      const viewer = new PhotoSwipe({
        dataSource: images,
        index: shots.indexOf(shot),
        bgOpacity: 0.9,
        showHideAnimationType: "fade",
        // 흰색 버튼과 화살표가 밝은 스크린샷에 묻히지 않게 이미지 바깥에 자리를 둔다
        paddingFn: ({ x }) => {
          const side = x >= 768 ? 76 : 0
          return { top: 60, bottom: 24, left: side, right: side }
        },
        ...this.labelsValue
      })
      viewer.on("destroy", () => { this.viewer = null })
      this.viewer = viewer
      viewer.init()
    } catch {
      window.location.assign(shot.dataset[theme])
    } finally {
      this.opening = false
    }
  }

  // PhotoSwipe 는 원본의 가로세로 크기를 미리 알아야 한다
  imageFor(item, theme) {
    return new Promise((resolve) => {
      const image = new Image()
      const done = () => resolve({
        src: item.dataset[theme],
        width: image.naturalWidth || 1200,
        height: image.naturalHeight || 900,
        alt: item.querySelector("img").alt
      })
      image.onload = image.onerror = done
      image.src = item.dataset[theme]
    })
  }
}
