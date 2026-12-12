# 서비스신청 폼에서 "관련 프로그램" 선택 칸을 보여줄 상품인지 (기본 false)
# 현재는 프로그램 설치(1)·맞춤 수정(2) 상품만 사용
class AddUseProgramToProducts < ActiveRecord::Migration[7.1]
  def up
    add_column :products, :use_program, :boolean, default: false, null: false
    execute "UPDATE products SET use_program = #{connection.quoted_true} WHERE id IN (1, 2)"
  end

  def down
    remove_column :products, :use_program
  end
end
