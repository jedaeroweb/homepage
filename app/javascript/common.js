
(() => {
    'use strict'

    // 저장값: 'light' | 'dark' | 'auto'. 저장값이 없으면 시스템 설정을 따른다.
    const getStoredTheme = () => localStorage.getItem('theme')
    const setStoredTheme = (theme) => localStorage.setItem('theme', theme)
    const systemTheme = () => window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light'

    const resolveTheme = (theme) => (!theme || theme === 'auto') ? systemTheme() : theme

    const applyTheme = (theme) => {
        document.documentElement.setAttribute('data-bs-theme', resolveTheme(theme))

        // 관리자 화면의 테마 드롭다운(light/dark/auto) 상태 표시
        const selected = theme || 'auto'
        document.querySelectorAll('[data-bs-theme-value]').forEach(button => {
            button.classList.toggle('active', button.getAttribute('data-bs-theme-value') === selected)
        })
        const iconElement = document.querySelector('.current-theme-icon')
        if (iconElement) {
            iconElement.textContent = document.querySelector('[data-bs-theme-value="' + selected + '"] .icon')?.textContent.trim() || ''
        }
    }

    // 클릭은 document 한 곳에서만 처리한다 (Turbo 이동 때마다 리스너가 중복되지 않도록)
    document.addEventListener('click', (event) => {
        const toggle = event.target.closest('[data-theme-toggle]')
        if (toggle) {
            const next = document.documentElement.getAttribute('data-bs-theme') === 'dark' ? 'light' : 'dark'
            setStoredTheme(next)
            applyTheme(next)
            return
        }

        const option = event.target.closest('[data-bs-theme-value]')
        if (option) {
            const theme = option.getAttribute('data-bs-theme-value')
            setStoredTheme(theme)
            applyTheme(theme)
        }
    })

    window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => {
        const stored = getStoredTheme()
        if (!stored || stored === 'auto') applyTheme(stored)
    })

    applyTheme(getStoredTheme())
    document.addEventListener('turbo:load', () => applyTheme(getStoredTheme()))
})()
