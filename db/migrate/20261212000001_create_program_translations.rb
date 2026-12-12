class CreateProgramTranslations < ActiveRecord::Migration[7.1]
  # 프로그램 제목/설명, 상세 본문, 링크 이름을 다국어(globalize)로 바꾼다.
  # 기존 값은 기본 언어(ko) 번역으로 옮겨진다.
  def up
    Program.create_translation_table!({ title: :string, description: :string }, { migrate_data: true })
    ProgramContent.create_translation_table!({ content: :text }, { migrate_data: true })
    ProgramLink.create_translation_table!({ title: :string }, { migrate_data: true })

    # 번역 값은 번역 테이블에만 저장되므로 원래 컬럼의 NOT NULL을 푼다
    change_column_null :programs, :title, true
    change_column_null :program_contents, :content, true
    change_column_null :program_links, :title, true
  end

  def down
    Program.drop_translation_table!(migrate_data: true)
    ProgramContent.drop_translation_table!(migrate_data: true)
    ProgramLink.drop_translation_table!(migrate_data: true)
  end
end
