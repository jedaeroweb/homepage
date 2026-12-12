# 주문(서비스신청)과 프로그램의 다대다 관계: 신청할 때 대상 프로그램을 골라서 함께 제출
class CreateOrdersPrograms < ActiveRecord::Migration[7.1]
  def change
    create_table :orders_programs do |t|
      t.references :order, null: false, foreign_key: true
      t.references :program, null: false, foreign_key: true
      t.timestamps
    end
    add_index :orders_programs, [:order_id, :program_id], unique: true
  end
end
