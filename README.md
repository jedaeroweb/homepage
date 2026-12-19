![Rails](https://img.shields.io/badge/Rails-7-red)
![License](https://img.shields.io/badge/License-MIT-green)
![Template](https://img.shields.io/badge/Template-Repository-blue)

**Website:** [English](https://www.jedaeroweb.co.kr/en) · [日本語](https://www.jedaeroweb.co.kr/ja) · [Español](https://www.jedaeroweb.co.kr/es) · [简体中文](https://www.jedaeroweb.co.kr/ch) · [한국어](https://www.jedaeroweb.co.kr)

**Manual:** [English](https://www.jedaeroweb.co.kr/en/manual) · [日本語](https://www.jedaeroweb.co.kr/ja/manual) · [Español](https://www.jedaeroweb.co.kr/es/manual) · [简体中文](https://www.jedaeroweb.co.kr/ch/manual) · [한국어](https://www.jedaeroweb.co.kr/manual)

- **English** – Free, open-source company website built with Ruby on Rails. Supports five languages, dark/light themes and online service requests.
- **日本語** – Ruby on Rails で作られた無料オープンソースの企業ホームページです。5言語、ダーク/ライトテーマ、オンラインのサービス申込に対応しています。
- **Español** – Sitio web de empresa gratuito y de código abierto hecho con Ruby on Rails. Incluye cinco idiomas, temas claro y oscuro y solicitudes de servicio en línea.
- **简体中文** – 基于 Ruby on Rails 的免费开源企业网站，支持五种语言、深色/浅色主题和在线服务申请。
- **한국어** – Ruby on Rails로 만든 무료 오픈소스 회사 홈페이지입니다. 5개 언어, 다크/라이트 테마, 온라인 서비스 신청을 지원합니다.

## 🔭 Overview

[www.jedaeroweb.co.kr](https://www.jedaeroweb.co.kr) source code

This is the official homepage of **Jedaeroweb**, a software development company.
It is built with [Rails](http://rubyonrails.org/) and [Bootstrap](http://getbootstrap.com),
and serves as a **template you can use to quickly build your own development company website**.

---

## ✨ Features

- Fully responsive Rails 7 application
- Clean, modern layout suitable for a software company
- Basic pages: Home, About, Services, Contact
- Easy to customize content and structure
- Ready-to-use template repository

---

## 🚀 Getting Started

```bash
git clone https://github.com/jedaeroweb/homepage.git
cd homepage
bundle install
rails db:create db:migrate db:seed
rails server
```

then visit

http://localhost:3000


> 로컬 환경에서 바로 실행해볼 수 있습니다.

---

## 📌 Server Requirements

[Rails](http://rubyonrails.org/) version 7 or newer is recommended.
> Rails 7 이상 환경을 권장합니다.

## 🔔 Telegram Notifications (optional)

Get a Telegram message whenever a new inquiry or order arrives. Set these environment variables (e.g. in `.env` in production):

```bash
TELEGRAM_BOT_TOKEN=   # issued by @BotFather
TELEGRAM_CHAT_ID=     # chat that receives the messages
SITE_URL=https://www.example.com   # base URL of the admin links
```

Run `bin/rails telegram:test` to check the settings.
> 값이 없으면 알림을 보내지 않습니다.

## 🛠 Tech Stack

- Ruby on Rails
- MySQL / PostgreSQL / SQLite (any database supported by Rails)
- HTML / CSS
- JavaScript

## 📜 License

MIT License – completely free to use and modify
> 개인·상업적 사용 모두 완전히 자유롭습니다.

## ✍️ Author

[Jedaeroweb](https://www.jedaeroweb.co.kr)
> 작성자 = 제대로웹

