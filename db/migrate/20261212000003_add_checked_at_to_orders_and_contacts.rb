class AddCheckedAtToOrdersAndContacts < ActiveRecord::Migration[7.1]
  # 관리자가 주문/상담 상세를 연 시각. NULL이면 아직 확인 안 함(관리자 메뉴 배지 숫자).
  def up
    add_column :orders, :checked_at, :datetime
    add_column :contacts, :checked_at, :datetime
    add_index :orders, :checked_at
    add_index :contacts, :checked_at

    # 이미 들어와 있던 주문/상담은 확인한 것으로 본다(배지는 이후 새로 들어온 것만)
    execute "UPDATE orders SET checked_at = created_at"
    execute "UPDATE contacts SET checked_at = created_at"
  end

  def down
    remove_index :contacts, :checked_at
    remove_index :orders, :checked_at
    remove_column :contacts, :checked_at
    remove_column :orders, :checked_at
  end
end
