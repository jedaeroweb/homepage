class Admin::HomeController < Admin::AdminController
  # 관리자 홈: 주문·결제 요약 + 상담 요약
  def index
    today = Time.zone.today
    this_month = today.beginning_of_month.beginning_of_day..today.end_of_day

    orders = Order.where(enable: true)
    month_orders = orders.where(created_at: this_month)
    unpaid = orders.unpaid

    @order_stats = {
      today: orders.where(created_at: today.all_day).count,
      month: month_orders.count,
      month_amount: month_orders.total_amount,
      month_paid: month_orders.sum(:payment),
      unpaid: unpaid.count,
      outstanding: unpaid.outstanding_amount,
      unchecked: Order.unchecked.count
    }
    @recent_orders = orders.with_amount.includes(:user).order(created_at: :desc, id: :desc).limit(5)

    contacts = Contact.where(enable: true)
    @contact_stats = {
      unchecked: contacts.unchecked.count,
      today: contacts.where(created_at: today.all_day).count,
      month: contacts.where(created_at: this_month).count,
      total: contacts.count
    }
    @recent_contacts = contacts.order(created_at: :desc, id: :desc).limit(5)
  end
end
