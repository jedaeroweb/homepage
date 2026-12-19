class Order < ApplicationRecord
  include AdminCheckable
  include TelegramNotifiable
  after_initialize :default_values

  validates_presence_of :user_id,:price,:discount,:payment
  validates :title,
            presence: true,
            length: {
              maximum: 60,
              too_long: "제목은 60자 이내여야 합니다."
            }
  belongs_to :user, counter_cache: true
  has_many :accounts_orders, dependent: :destroy
  has_many :orders_products, dependent: :destroy
  has_many :products, :through => :orders_products
  has_many :orders_programs, dependent: :destroy, inverse_of: :order
  has_many :programs, :through => :orders_programs
  has_many :accounts, :through => :accounts_orders
  has_one :order_content, dependent: :destroy

  # 주문 금액 = 주문상품 가격 합계(없으면 orders.price) - 할인. 사이트 주문은 가격이 orders_products에만 들어간다.
  AMOUNT_SQL = "(COALESCE((SELECT SUM(op.price) FROM orders_products op WHERE op.order_id = orders.id), orders.price) - orders.discount)".freeze

  # 결제 대기: 받은 금액(payment)이 없거나 주문 금액보다 적은 주문
  scope :unpaid, -> { where(Arel.sql("orders.payment <= 0 OR orders.payment < #{AMOUNT_SQL}")) }
  scope :with_amount, -> { select(Arel.sql("orders.*, #{AMOUNT_SQL} AS amount_value")) }

  def self.total_amount
    sum_expression(AMOUNT_SQL)
  end

  def self.outstanding_amount
    sum_expression("CASE WHEN #{AMOUNT_SQL} > orders.payment THEN #{AMOUNT_SQL} - orders.payment ELSE 0 END")
  end

  # SQL Server는 SUM() 안에 서브쿼리를 쓸 수 없어서, 주문별 값을 먼저 구한 뒤 바깥에서 더한다
  def self.sum_expression(sql)
    rows = select(Arel.sql("#{sql} AS amount_value"))
    unscoped.from(rows, :order_amounts).sum(Arel.sql("order_amounts.amount_value"))
  end
  private_class_method :sum_expression

  def amount
    return amount_value.to_i if has_attribute?(:amount_value)

    products_total = orders_products.sum(:price)
    (products_total.positive? ? products_total : price.to_i) - discount.to_i
  end

  def paid?
    payment.to_i.positive? && payment.to_i >= amount
  end

  accepts_nested_attributes_for :order_content, allow_destroy: true, reject_if: proc { |attrs| attrs['content'].blank? }

  private

  def default_values
    self.transaction_date ||= Date.today
  end
end
