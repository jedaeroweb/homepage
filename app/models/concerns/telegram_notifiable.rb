# 새로 저장되면 텔레그램 알림을 보낸다. 저장이 확정된 뒤 백그라운드로 보내므로 접수에는 영향이 없다.
module TelegramNotifiable
  extend ActiveSupport::Concern

  included do
    after_create_commit { TelegramNotificationJob.perform_later(self) if TelegramNotifier.enabled? }
  end
end
