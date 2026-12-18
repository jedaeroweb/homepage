# 언어와 주소 앞부분의 대응. 한국어(기본)는 앞부분이 없다: /programs/1, /en/programs/1, /ch/programs/1
# 라우트, 컨트롤러, 사이트맵이 모두 이 규칙을 쓴다.
module LocalePaths
  SEGMENTS = { 'en' => 'en', 'ja' => 'ja', 'zh-CN' => 'ch', 'es' => 'es' }.freeze
  PATTERN = Regexp.union(SEGMENTS.values)

  module_function

  # 주소 앞부분. 기본 언어는 nil
  def segment(locale)
    SEGMENTS[locale.to_s]
  end

  # 주소 앞부분(ch)이나 언어 코드(zh-CN)를 언어 코드로. 모르는 값은 nil
  def locale_for(value)
    value = value.to_s
    return value if I18n.available_locales.map(&:to_s).include?(value)
    SEGMENTS.key(value)
  end

  # 같은 페이지의 다른 언어 주소. localize('/en/faqs', 'ja') => '/ja/faqs'
  def localize(path, locale)
    bare = path.sub(%r{\A/+}, '/').sub(%r{\A/#{PATTERN}(?=/|\z)}, '')
    bare = '' if bare == '/'
    prefix = segment(locale)
    result = prefix ? "/#{prefix}#{bare}" : bare
    result.empty? ? '/' : result
  end
end
