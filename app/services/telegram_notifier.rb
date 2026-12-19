require "net/http"

# 텔레그램 봇으로 관리자에게 메시지를 보낸다.
# TELEGRAM_BOT_TOKEN, TELEGRAM_CHAT_ID 가 모두 있을 때만 동작한다.
class TelegramNotifier
  class Error < StandardError; end

  def self.enabled?
    ENV["TELEGRAM_BOT_TOKEN"].present? && ENV["TELEGRAM_CHAT_ID"].present?
  end

  def self.deliver(text)
    uri = URI("https://api.telegram.org/bot#{ENV['TELEGRAM_BOT_TOKEN']}/sendMessage")
    request = Net::HTTP::Post.new(uri, "Content-Type" => "application/json")
    request.body = { chat_id: ENV["TELEGRAM_CHAT_ID"], text: text, link_preview_options: { is_disabled: true } }.to_json
    response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 10) { |http| http.request(request) }
    # 주소에 봇 토큰이 들어 있으므로 오류에는 응답만 남긴다
    raise Error, "HTTP #{response.code} #{response.body}" unless response.is_a?(Net::HTTPSuccess)
  end
end
