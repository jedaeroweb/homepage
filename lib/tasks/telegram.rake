namespace :telegram do
  desc '텔레그램 알림 설정 확인용 메시지를 보낸다'
  task test: :environment do
    abort 'TELEGRAM_BOT_TOKEN 과 TELEGRAM_CHAT_ID 를 설정하세요.' unless TelegramNotifier.enabled?

    TelegramNotifier.deliver('✅ 텔레그램 알림이 연결되었습니다.')
    puts '텔레그램: 테스트 메시지를 보냈습니다.'
  end
end
