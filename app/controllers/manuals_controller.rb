# 사용법: /manual = Ruby on Rails 프로그램, /manual/react = React·Next.js 프로그램.
# 설명서는 하나이고 그 안에서 종류만 고르므로 단수 리소스로 둔다.
class ManualsController < ApplicationController
  before_action { @controller_name = t(:menu_manual) }

  def show
    @title = t('manual.title')
  end

  def react
    @title = t('manual_js.title')
  end
end
