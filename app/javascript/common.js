
(() => {
    'use strict'

    // 저장값: 'light' | 'dark' | 'auto'. 저장값이 없으면 시스템 설정을 따른다.
    const getStoredTheme = () => localStorage.getItem('theme')
    const setStoredTheme = (theme) => localStorage.setItem('theme', theme)
    const systemTheme = () => window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light'

    const resolveTheme = (theme) => (!theme || theme === 'auto') ? systemTheme() : theme

    const applyTheme = (theme) => {
        document.documentElement.setAttribute('data-bs-theme', resolveTheme(theme))
    }

    // 클릭은 document 한 곳에서만 처리한다 (Turbo 이동 때마다 리스너가 중복되지 않도록)
    document.addEventListener('click', (event) => {
        const toggle = event.target.closest('[data-theme-toggle]')
        if (toggle) {
            const next = document.documentElement.getAttribute('data-bs-theme') === 'dark' ? 'light' : 'dark'
            setStoredTheme(next)
            applyTheme(next)
        }
    })

    window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => {
        const stored = getStoredTheme()
        if (!stored || stored === 'auto') applyTheme(stored)
    })

    applyTheme(getStoredTheme())
    document.addEventListener('turbo:load', () => applyTheme(getStoredTheme()))

    // 메뉴를 연 채로 이동했다가 뒤로 왔을 때 열린 모습이 남지 않도록 닫은 상태로 저장
    document.addEventListener('turbo:before-cache', () => {
        const menu = document.getElementById('offcanvasNavbar')
        if (!menu) return

        menu.classList.remove('show', 'showing', 'hiding')
        menu.removeAttribute('aria-modal')
        menu.removeAttribute('role')
        menu.querySelectorAll('.show').forEach(element => element.classList.remove('show'))
        menu.querySelectorAll('[aria-expanded]').forEach(button => {
            button.setAttribute('aria-expanded', 'false')
            if (button.dataset.bsToggle === 'collapse') button.classList.add('collapsed')
        })
        document.querySelectorAll('.offcanvas-backdrop').forEach(element => element.remove())
        document.body.style.removeProperty('overflow')
        document.body.style.removeProperty('padding-right')
    })
})()
