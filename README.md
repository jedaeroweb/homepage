# Jedaeroweb Homepage – Free Company Website Template (Ruby on Rails 8)

[![Rails 8.1](https://img.shields.io/badge/Rails-8.1-D30001?logo=rubyonrails&logoColor=white)](https://rubyonrails.org/)
[![Bootstrap 5.3](https://img.shields.io/badge/Bootstrap-5.3-7952B3?logo=bootstrap&logoColor=white)](https://getbootstrap.com/)
[![MIT License](https://img.shields.io/badge/License-MIT-green)](license.txt)
[![Use this template](https://img.shields.io/badge/Use_this-template-2ea44f?logo=github)](https://github.com/jedaeroweb/homepage/generate)
[![GitHub stars](https://img.shields.io/github/stars/jedaeroweb/homepage?style=social)](https://github.com/jedaeroweb/homepage)

**A complete, open-source website for software companies, agencies and freelancers.** Introduce your business, show your work and take service requests online, in five languages, with an admin panel to manage it all.

It is the real source code of [www.jedaeroweb.co.kr](https://www.jedaeroweb.co.kr/en), running in production.

### [🌐 Live site](https://www.jedaeroweb.co.kr/en) · [📖 Step-by-step manual](https://www.jedaeroweb.co.kr/en/manual) · [🚀 Quick start](#-quick-start) · [🇰🇷 한국어](#-한국어)

<a href="https://www.jedaeroweb.co.kr/en">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="public/images/company3.webp">
    <img src="public/images/company3_light.webp" alt="Home page of the Jedaeroweb company website template built with Ruby on Rails" width="800">
  </picture>
</a>

| Portfolio | Service list | Service request |
|:---:|:---:|:---:|
| <picture><source media="(prefers-color-scheme: dark)" srcset="public/images/company6.webp"><img src="public/images/company6_light.webp" alt="Portfolio page listing programs with screenshots" width="260"></picture> | <picture><source media="(prefers-color-scheme: dark)" srcset="public/images/company4.webp"><img src="public/images/company4_light.webp" alt="Service list page with request buttons" width="260"></picture> | <picture><source media="(prefers-color-scheme: dark)" srcset="public/images/company5.webp"><img src="public/images/company5_light.webp" alt="Service detail page explaining how to send a request" width="260"></picture> |

## ✨ Features

- **Portfolio** – present your projects with screenshots, demo, GitHub and download links
- **Online service requests** – visitors pick a service and send a request form
- **Contact form, notices and FAQ**
- **Admin panel** – manage projects, services, requests, inquiries, notices, FAQs and users
- **Five languages** – English, 日本語, Español, 简体中文, 한국어, each with its own URLs
- **Dark and light themes**, responsive on phones and desktops
- **SEO built in** – meta tags, multilingual sitemap, structured data (JSON-LD), RSS and IndexNow
- **Spam protection** with Cloudflare Turnstile
- **Optional integrations** – Telegram alerts, Google Analytics and Azure Storage

## 🚀 Quick Start

You need **Ruby 3.2+** (3.3 recommended), **Node.js with Yarn** and **libvips** (with WebP support). SQLite is the default database, so there is no database server to set up.

```bash
git clone https://github.com/jedaeroweb/homepage.git
cd homepage
bundle config set --local without production
bundle install
yarn install && yarn build:css
bin/rails db:create db:migrate db:seed
bin/rails server
```

Open **http://localhost:3000**. Sample projects, services and FAQs are already there.

To open the admin panel, sign in at **http://localhost:3000/admins/login** with the account on the first line of [`db/seeds.rb`](db/seeds.rb). `/admin` returns a 404 until you sign in.

> [!WARNING]
> The sample admin account is public. Change its email and password in `db/seeds.rb` before seeding a live site.

New to Rails? The manual covers Ubuntu, macOS and Windows, from installing Ruby to going live with your own domain:
[English](https://www.jedaeroweb.co.kr/en/manual) · [日本語](https://www.jedaeroweb.co.kr/ja/manual) · [Español](https://www.jedaeroweb.co.kr/es/manual) · [简体中文](https://www.jedaeroweb.co.kr/ch/manual) · [한국어](https://www.jedaeroweb.co.kr/manual)

## 🎨 Make It Yours

| To change | Edit |
|---|---|
| Projects, services, notices, FAQs | Admin panel |
| Text and translations | `config/locales/` |
| Colors and styles | `app/assets/stylesheets/`, then run `yarn build:css` |
| Page layout | `app/views/` |
| Starter data | `db/seeds.rb`, `db/seeds/` |
| Domain in the sitemap | `config/sitemap.rb` |

Run `bin/dev` to start the server and rebuild CSS as you edit. Run the tests with `bin/rails test`.

## ⚙️ Settings

All of these are optional in development. **In production the Turnstile keys are required**: without them, contact and service request forms are rejected. You can put the variables in `.env` in production.

| Variable | Purpose |
|---|---|
| `TURNSTILE_SITE_KEY`, `TURNSTILE_SECRET_KEY` | Cloudflare Turnstile spam protection (**required in production**) |
| `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID` | Telegram message for each new inquiry or request |
| `SITE_URL` | Base URL of the admin links in those messages; set it to your own domain |
| `GTAG_ID` | Google Analytics |
| `FOG_PROVIDER`, `FOG_DIRECTORY`, `AZURE_STORAGE_ACCOUNT_NAME`, `AZURE_STORAGE_ACCESS_KEY` | Azure Storage for uploads and assets |

Check the Telegram settings with `bin/rails telegram:test`.

## 🛠 Tech Stack

Ruby on Rails 8.1 · Hotwire (Turbo, Stimulus) · Bootstrap 5.3 · Sass · Rails built-in authentication · CanCanCan · SQLite by default, with [MySQL, PostgreSQL and SQL Server](https://www.jedaeroweb.co.kr/en/manual) covered in the manual · Redis in production

## 🧩 More Free Rails Projects

- [community](https://github.com/jedaeroweb/community) – community and forum platform
- [cafe](https://github.com/jedaeroweb/cafe) – order management for cafes and small shops
- [pamphlet](https://github.com/jedaeroweb/pamphlet) – simple brochure-style website
- [home_renovation](https://github.com/jedaeroweb/home_renovation) – reverse auction platform for interior renovation

[See all projects →](https://www.jedaeroweb.co.kr/en/programs)

## 🤝 Help and Contributing

- Found a bug or have an idea? [Open an issue](https://github.com/jedaeroweb/homepage/issues) or send a pull request.
- Want it installed or customized for you? [Request a service](https://www.jedaeroweb.co.kr/en/orders) or [contact us](https://www.jedaeroweb.co.kr/en/contacts).
- If this project is useful to you, **a ⭐ helps other people find it.**

## 🇰🇷 한국어

**Ruby on Rails 8로 만든 무료 오픈소스 회사 홈페이지입니다.** 개발사, 에이전시, 프리랜서가 회사와 작업물을 소개하고 온라인으로 서비스 신청까지 받을 수 있습니다. 실제 운영 중인 [제대로웹](https://www.jedaeroweb.co.kr)의 소스 그대로입니다.

- 프로그램(포트폴리오) 소개, 온라인 서비스 신청, 문의, 공지사항, FAQ
- 프로그램, 서비스, 신청, 문의 등을 관리하는 관리자 화면
- 5개 언어, 다크/라이트 테마, 모바일 대응
- 다국어 사이트맵, 구조화 데이터 등 검색엔진 최적화(SEO)
- 새 문의와 신청을 텔레그램으로 알림 (선택)

설치 명령은 위의 [Quick Start](#-quick-start)와 같습니다. 관리자 화면은 `/admins/login`에서 로그인하며, 계정은 `db/seeds.rb` 첫 줄에 있습니다. **공개된 계정이므로 실제 서비스에서는 시드를 넣기 전에 꼭 바꾸세요.**

[📖 한국어 설치 설명서](https://www.jedaeroweb.co.kr/manual) · [설치·맞춤 제작 신청](https://www.jedaeroweb.co.kr/orders) · [문의하기](https://www.jedaeroweb.co.kr/contacts)

도움이 되셨다면 ⭐ Star를 눌러 주세요.

## 🌏 Other Languages

- **日本語** – Ruby on Rails 8 で作られた無料オープンソースの企業ホームページです。5言語、ダーク/ライトテーマ、オンラインのサービス申込、管理画面に対応しています。[サイト](https://www.jedaeroweb.co.kr/ja) · [マニュアル](https://www.jedaeroweb.co.kr/ja/manual)
- **Español** – Sitio web de empresa gratuito y de código abierto hecho con Ruby on Rails 8. Incluye cinco idiomas, temas claro y oscuro, solicitudes de servicio en línea y panel de administración. [Sitio](https://www.jedaeroweb.co.kr/es) · [Manual](https://www.jedaeroweb.co.kr/es/manual)
- **简体中文** – 基于 Ruby on Rails 8 的免费开源企业网站，支持五种语言、深色/浅色主题、在线服务申请和管理后台。[网站](https://www.jedaeroweb.co.kr/ch) · [使用手册](https://www.jedaeroweb.co.kr/ch/manual)

## 📜 License

[MIT](license.txt) – free for personal and commercial use. Made by [Jedaeroweb (제대로웹)](https://www.jedaeroweb.co.kr/en).
