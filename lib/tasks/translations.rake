namespace :db do
  namespace :seed do
    desc '다국어 번역 데이터(db/seeds/translations.rb)만 넣는다. 기존 데이터는 그대로 두고 번역만 추가/갱신'
    task translations: :environment do
      load Rails.root.join('db', 'seeds', 'translations.rb')
      puts '번역 데이터를 반영했습니다.'
    end

    desc '상품 설명(db/seeds/product_descriptions.rb)만 넣는다. 직접 고친 설명은 그대로 둔다 (FORCE=1 이면 덮어씀)'
    task products: :environment do
      load Rails.root.join('db', 'seeds', 'product_descriptions.rb')
    end
  end
end
