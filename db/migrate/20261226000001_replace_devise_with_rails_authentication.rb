# Devise 컬럼을 has_secure_password 와 sessions 테이블로 바꾼다. 비밀번호 해시는 그대로 옮긴다.
class ReplaceDeviseWithRailsAuthentication < ActiveRecord::Migration[8.1]
  def change
    create_table :sessions do |t|
      t.references :authenticatable, polymorphic: true, null: false
      t.string :ip_address
      t.string :user_agent
      t.boolean :remember, null: false, default: false
      t.timestamps
    end

    %i[admins users].each do |table|
      rename_column table, :encrypted_password, :password_digest
      remove_column table, :remember_created_at, :datetime, precision: nil
      remove_column table, :sign_in_count, :integer, default: 0
      remove_column table, :current_sign_in_at, :datetime, precision: nil
      remove_column table, :last_sign_in_at, :datetime, precision: nil
      remove_column table, :current_sign_in_ip, :string
      remove_column table, :last_sign_in_ip, :string
    end
  end
end
