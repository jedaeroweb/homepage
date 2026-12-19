# 새 문의/주문을 텔레그램으로 알린다.
class TelegramNotificationJob < ApplicationJob
  discard_on ActiveJob::DeserializationError

  retry_on StandardError, wait: 10.seconds, attempts: 3 do |_job, error|
    Rails.logger.error("텔레그램 알림 실패: #{error.class}: #{error.message}")
  end

  def perform(record)
    # 방문자가 보던 언어와 상관없이 관리자에게는 기본 언어로 보낸다
    I18n.with_locale(I18n.default_locale) { TelegramNotifier.deliver(message_for(record)) }
  end

  private

  # 고객 이메일과 본문은 외부 서비스로 보내지 않고 관리자 화면 링크로 대신한다
  def message_for(record)
    lines =
      case record
      when Order
        programs = record.programs.map(&:title).join(", ")
        ["🛒 새 주문", "제목: #{record.title}", "이름: #{record.user.name}", ("프로그램: #{programs}" if programs.present?)]
      when Contact
        ["📩 새 문의", "제목: #{record.title}", "이름: #{record.name}"]
      end
    [*lines.compact, admin_url(record)].join("\n")
  end

  def admin_url(record)
    host = ENV["SITE_URL"].presence || "https://www.jedaeroweb.co.kr"
    Rails.application.routes.url_helpers.polymorphic_url([:admin, record], host: host)
  end
end
