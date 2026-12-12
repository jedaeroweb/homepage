# 주문(서비스신청)과 프로그램의 다대다 관계: 신청할 때 대상 프로그램을 골라서 함께 제출
#
# 운영 MySQL의 오래된 테이블(programs 등)은 id가 int라서, t.references 기본값(bigint)으로
# 외래키를 걸면 "incompatible" 오류가 난다. 참조하는 테이블의 id 타입(int/bigint)을 읽어서 맞춘다.
class CreateOrdersPrograms < ActiveRecord::Migration[7.1]
  def up
    # MySQL은 DDL이 트랜잭션으로 묶이지 않아, 이전 실패로 반쯤 만들어진 테이블이 남았을 수 있다 (새 테이블이라 데이터 없음)
    drop_table :orders_programs, if_exists: true

    create_table :orders_programs do |t|
      t.references :order, null: false, type: id_type_of(:orders), index: true
      t.references :program, null: false, type: id_type_of(:programs), index: true
      t.timestamps
    end
    add_index :orders_programs, [:order_id, :program_id], unique: true
    add_foreign_key :orders_programs, :orders
    add_foreign_key :orders_programs, :programs
  end

  def down
    drop_table :orders_programs, if_exists: true
  end

  private

  # 참조 대상 테이블 id 컬럼과 같은 정수 타입
  def id_type_of(table)
    column = connection.columns(table).find { |c| c.name == 'id' }
    column&.sql_type.to_s =~ /bigint/i ? :bigint : :integer
  end
end
