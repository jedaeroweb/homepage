class OrdersProgram < ApplicationRecord
  belongs_to :order, inverse_of: :orders_programs
  belongs_to :program

  validates :program_id, uniqueness: { scope: :order_id }
end
