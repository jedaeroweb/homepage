# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "rails-ujs", to: "rails-ujs.js"
pin "trix"
pin "bootstrap", to: "bootstrap.min.js"
pin "common", to: "common.js"
# PhotoSwipe 5.4.4, MIT (photoswipe.css 와 같은 버전). 스크린샷을 누를 때만 내려받는다
pin "photoswipe", to: "photoswipe.esm.js", preload: false
pin "@rails/actiontext", to: "actiontext.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
