require 'net/http'
require 'json'
require 'zlib'

namespace :indexnow do
  desc '사이트맵에서 지난 제출 이후 변경되거나 새로 생긴 URL을 IndexNow(Bing, 네이버 등)에 제출. DRY_RUN=1 이면 출력만, ALL=1 이면 전체 제출'
  task submit: :environment do
    # 공개용 키. public/<키>.txt 파일과 값이 같아야 한다.
    key = '40426906300909414b222295ca01034e'
    dry_run = ENV['DRY_RUN'].present?
    sitemap = Rails.public_path.join('sitemap.xml.gz')
    # log 는 배포 간에 공유되는 폴더라 마지막 제출 시각이 유지된다.
    state = Rails.root.join('log', 'indexnow_submitted_at')
    known_file = Rails.root.join('log', 'indexnow_urls') # 이미 알린 주소. 주소 구조가 바뀌면 새 주소도 제출하기 위해 둔다

    abort 'IndexNow: production 에서만 제출합니다. (확인만 하려면 DRY_RUN=1)' unless Rails.env.production? || dry_run

    # 검색엔진 알림 실패 때문에 배포가 중단되지 않도록 오류는 출력만 한다.
    begin
      generated_at = sitemap.mtime
      since = Time.iso8601(state.read.strip) if state.exist? && known_file.exist? && ENV['ALL'].blank?
      known = since ? known_file.readlines(chomp: true).to_set : Set.new
      all_urls = []

      doc = Nokogiri::XML(Zlib::GzipReader.open(sitemap.to_s, &:read)).remove_namespaces!
      urls = doc.xpath('/urlset/url').filter_map do |node|
        lastmod = node.at_xpath('lastmod')&.text
        loc = node.at_xpath('loc').text
        all_urls << loc
        loc if since.nil? || lastmod.blank? || !known.include?(loc) || Time.iso8601(lastmod) >= since
      end.uniq

      if dry_run
        puts urls, "IndexNow: 제출 대상 #{urls.size}개 (DRY_RUN)"
      elsif urls.empty?
        puts 'IndexNow: 변경된 URL이 없습니다.'
      else
        host = URI(urls.first).host
        uri = URI('https://api.indexnow.org/indexnow')
        # IndexNow 는 요청당 최대 10,000개
        urls.each_slice(10_000) do |list|
          request = Net::HTTP::Post.new(uri, 'Content-Type' => 'application/json; charset=utf-8')
          request.body = { host: host, key: key, keyLocation: "https://#{host}/#{key}.txt", urlList: list }.to_json
          response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 10, read_timeout: 20) { |http| http.request(request) }
          raise "HTTP #{response.code} #{response.body}" unless response.is_a?(Net::HTTPSuccess)
        end
        state.write(generated_at.iso8601)
        known_file.write(all_urls.uniq.join("\n"))
        puts "IndexNow: #{urls.size}개 URL을 제출했습니다."
      end
    rescue StandardError => e
      warn "IndexNow 제출 실패: #{e.class}: #{e.message}"
    end
  end
end
