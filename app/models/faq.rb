class Faq < ApplicationRecord
  # 본문은 ActionText라 globalize로 번역할 수 없어서 언어별 rich text를 따로 둔다.
  # content: 한국어(기본), content_en: 영어, content_ja: 일본어, content_zh_cn: 중국어(간체), content_es: 스페인어
  has_rich_text :content
  has_rich_text :content_en
  has_rich_text :content_ja
  has_rich_text :content_zh_cn
  has_rich_text :content_es

  TRANSLATED_CONTENT = { 'en' => :content_en, 'ja' => :content_ja, 'zh-CN' => :content_zh_cn, 'es' => :content_es }.freeze

  # 현재 언어의 본문. 번역이 없으면 한국어 본문을 보여준다.
  def localized_content
    name = TRANSLATED_CONTENT[I18n.locale.to_s]
    translated = name && public_send(name)
    translated.present? ? translated : content
  end
  validates_presence_of :title
  translates :title
  belongs_to :faq_category, counter_cache: true
end
