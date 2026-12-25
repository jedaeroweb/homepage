Admin.create!(:id => 1, :email => 'admin1@jedaeroweb.co.kr', :name => '잠자는-사자', :password => 'a12345', :password_confirmation => 'a12345')
#Admin.create!(:id => 2, :email => 'user1@edaeroweb.co.kr', :name => '사용자1', :password => 'a12345', :password_confirmation => 'a12345')
#Admin.create!(:id => 3, :email => 'user2@jedaeroweb.co.kr', :name => '사용자2', :password => 'a12345', :password_confirmation => 'a12345')

Role.create!(id: 1, title: '관리자', role: 'administrator')
#Role.create!(id: 2, title: '보조관리자', role: 'sub_administrator')
#Role.create!(id: 3, title: '운영자', role: 'operator')

RoleAdmin.create!(role_id: 1, admin_id: 1)

AuthenticationProvider.create!(name: 'kakao')
AuthenticationProvider.create!(name: 'twitter')
AuthenticationProvider.create!(name: 'google_oauth2')
AuthenticationProvider.create!(name: 'apple')
AuthenticationProvider.create!(name: 'facebook')
AuthenticationProvider.create!(name: 'naver')

ProductCategory.create!(id: 1, title: '제대로웹 프로그램 설치, 설정',product_category_content_attributes: {content: '제대로웹의 프로그램으로 웹사이트를, 나의 도메인으로 작동시킬수 있습니다.'})
ProductCategory.create!(id: 2, title: '제대로웹 프로그램 수정, 커스텀 서비스',product_category_content_attributes: {content: '제대로웹 프로그램을 내가 원하는 방식으로 수정하여 맞춤 제작 합니다.'})
ProductCategory.create!(id: 3, title: '웹,앱 제작, 유지보수',product_category_content_attributes: {content: '새로운 웹 또는 앱 프로그램 제작, 기존에 가지고 있는 프로그램 유지보수'})
ProductCategory.create!(id: 4, title: '서버관련',product_category_content_attributes: {content: '서버 설치,설정, 이전등의 작업'})

Product.create!(id: 1, product_category_id: 1, title: '기본 제대로웹 프로그램 설치, 설정', price: 550000, use_program: true)

Product.create!(id: 2, product_category_id: 2, title: '제대로웹 프로그램 맞춤 수정', price: 950000, use_program: true)

Product.create!(id: 3, product_category_id: 3, title: '문제점개선', price: 300000)
Product.create!(id: 4, product_category_id: 3, title: '속도개선', price: 300000)

Product.create!(id: 5, product_category_id: 4, title: '서버 설치,설정', price: 300000)
Product.create!(id: 6, product_category_id: 4, title: '서버 이전', price: 300000)
Product.create!(id: 7, product_category_id: 4, title: '서버 기술지원', price: 300000)
# 상품 설명은 맨 아래 db/seeds/product_descriptions.rb 에서 넣는다

ProgramLanguage.create!(:id=>1,:title=>'ruby',:link=>'https://www.ruby-lang.org/',:enable=>1)
ProgramLanguage.create!(:id=>2,:title=>'PHP',:link=>'https://www.php.net/',:enable=>1)
ProgramLanguage.create!(:id=>3,:title=>'CSS',:link=>nil,:enable=>1)
ProgramLanguage.create!(:id=>4,:title=>'javascript',:link=>nil,:enable=>1)
ProgramLanguage.create!(:id=>5,:title=>'java',:link=>'https://www.java.com/',:enable=>1)
ProgramLanguage.create!(:id=>6,:title=>'python',:link=>'https://www.python.org/',:enable=>1)

ProgramCategory.create!(:id=>1,:program_language_id=>1,:title=>'Ruby on Rails',:link=>'http://rubyonrails.org/')
ProgramCategory.create!(:id=>2,:program_language_id=>2,:title=>'Pure PHP')
ProgramCategory.create!(:id=>3,:program_language_id=>2,:title=>'Wordpress',:link=>'https://wordpress.org/')
ProgramCategory.create!(:id=>4,:program_language_id=>2,:title=>'Mediawiki',:link=>'https://www.mediawiki.org/wiki/MediaWiki')
ProgramCategory.create!(:id=>5,:program_language_id=>2,:title=>'Codeigniter',:link=>'https://codeigniter.com/')
ProgramCategory.create!(:id=>7,:program_language_id=>3,:title=>'Boostrap',:link=>'http://getbootstrap.com/',:main=>false)
ProgramCategory.create!(:id=>8,:program_language_id=>4,:title=>'Jquery',:link=>'https://jquery.com/',:main=>false)
ProgramCategory.create!(:id=>9,:program_language_id=>4,:title=>'React',:link=>'https://react.dev/')
ProgramCategory.create!(:id=>10,:program_language_id=>4,:title=>'Next.js',:link=>'https://nextjs.org/')


# picture: 다크 테마용(기본), light_picture: 라이트 테마용(선택)
Program.create!(:id=>1,:title=>'무료 회사 홈페이지 프로그램',:description=>'지금 보고 계신 제대로웹 홈페이지입니다. 회사와 프로그램, 서비스를 소개하고 온라인 주문까지 받을 수 있는 회사 홈페이지 프로그램으로, 다크/라이트 테마와 다국어를 지원합니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "company3.webp")), light_picture: File.open(Rails.root.join("public", "images", "company3_light.webp")) }])
Program.create!(:id=>2,:title=>'무료 커뮤니티·게시판 프로그램',:description=>'자유 이야기, 질문과 답변, 블로그, 갤러리, 구인구직, 장터 게시판을 갖춘 회원 커뮤니티 프로그램입니다. 소셜 로그인과 포인트 적립을 지원하며 실제로 운영 중입니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "community3.webp")), light_picture: File.open(Rails.root.join("public", "images", "community3_light.webp")) }])
Program.create!(:id=>3,:title=>'인테리어 역경매 플랫폼',:description=>'고객이 원하는 시공 내용을 공고로 올리면 여러 업체가 입찰하고, 고객이 견적과 포트폴리오, 후기를 비교해 마음에 드는 업체를 골라 진행하는 역경매 쇼핑몰 프로그램입니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "interior2.webp")), light_picture: File.open(Rails.root.join("public", "images", "interior2_light.webp")) }])
Program.create!(:id=>4,:title=>'무료 소개 페이지(팜플릿) 프로그램',:description=>'회사, 가게, 단체를 소개하는 간단한 팜플릿형 홈페이지입니다. 소개, 연혁, 공지사항, 갤러리, 문의하기 등 꼭 필요한 기능만 담아 가볍고 빠르게 사이트를 만들 수 있습니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "pamphlet2.webp")), light_picture: File.open(Rails.root.join("public", "images", "pamphlet2_light.webp")) }])
Program.create!(:id=>5,:title=>'온라인 서명받기 프로그램',:description=>'특정 사안에 대해 온라인으로 서명을 받고 서명자 수를 바로 보여주는 서명 운동 프로그램입니다. 관련 기사, 제보, 제안 게시판에서 참여자끼리 의견을 나눌 수 있습니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "signature_movement2.webp")), light_picture: File.open(Rails.root.join("public", "images", "signature_movement2_light.webp")) }])
Program.create!(:id=>6,:title=>'무료 카페·매점 주문관리 프로그램',:description=>'카페, 매점 같은 소규모 매장을 위한 주문, 관리 프로그램입니다. 상품과 주문, 회원 포인트, 여러 지점, 매출까지 복잡한 POS 없이 꼭 필요한 기능만으로 관리합니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "cafe4.webp")), light_picture: File.open(Rails.root.join("public", "images", "cafe4_light.webp")) }])
Program.create!(:id=>7,:title=>'쇼핑몰',:description=>'상품을 등록하고 온라인으로 판매하는 쇼핑몰 프로그램입니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "shopping1.webp")), light_picture: File.open(Rails.root.join("public", "images", "shopping1_light.webp")) }],enable: true)
Program.create!(:id=>8,:title=>'설문조사',:description=>'문항을 등록해 온라인으로 설문조사를 진행하는 프로그램입니다. 단일·복수 선택, 직접 입력, 답변에 따라 이어지는 하위 질문을 지원하고 응답은 관리자 화면에서 확인합니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "survey1.webp")), light_picture: File.open(Rails.root.join("public", "images", "survey1_light.webp")) }])
Program.create!(:id=>9,:title=>'광고 관리·리워드 광고 프로그램',:description=>'광고를 등록해 일정과 대상을 정해 노출하고, 회원은 광고를 보고 포인트를 받는 리워드 광고 프로그램입니다. 모은 포인트는 룰렛, 포인트 상점, 현금전환에 쓰고 모든 내용은 관리자 화면에서 관리합니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "reward1.webp")), light_picture: File.open(Rails.root.join("public", "images", "reward1_light.webp")) }])
Program.create!(:id=>10,:title=>'헬스장관리',:description=>'헬스장, 피트니스 센터에서 회원 등록과 상담, 이용권, PT 수강, 출석, 락커와 운동복 대여, 상품 판매와 매출까지 한 곳에서 관리하는 프로그램입니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "fitness1.webp")), light_picture: File.open(Rails.root.join("public", "images", "fitness1_light.webp")) }],enable: false)
Program.create!(:id=>11,:title=>'수치해석 계산기',:description=>'4차 이하 방정식의 실수해를 모두 찾아 그래프로 보여주고, 뉴턴-랩슨법, 할선법, 이분법, 가위치법이 해를 찾아가는 과정을 단계별로 비교하는 무료 계산기입니다.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "numerical_analysis1.webp")), light_picture: File.open(Rails.root.join("public", "images", "numerical_analysis1_light.webp")) }])
Program.create!(:id=>12,:title=>'택배 분류 퍼즐',:description=>'컨베이어 벨트로 쏟아지는 택배를 제한 시간 안에 알맞은 RT로 분류하는 무료 웹게임입니다. 다섯 개 라인을 통과하고 닉네임으로 순위를 겨뤄 보세요.',program_pictures_attributes: [{ picture: File.open(Rails.root.join("public", "images", "parcel_sorter1.webp")), light_picture: File.open(Rails.root.join("public", "images", "parcel_sorter1_light.webp")) }])


# 프로그램 상세 소개글 (ProgramContent id = Program id, simple_format 으로 출력: 빈 줄 = 문단, 줄바꿈 = <br>)
program_contents = {
  1 => '
지금 보고 계신 제대로웹 홈페이지의 소스입니다. 회사 소개와 함께 프로그램, 서비스를 소개하고 온라인으로 주문까지 받을 수 있는 회사 홈페이지 프로그램입니다.

· 회사 소개, 공지사항, 자주 묻는 질문(FAQ), 문의하기
· 프로그램 목록과 상세 소개 (스크린샷, 체험, github, 다운로드 링크)
· 서비스(상품) 목록과 온라인 주문, 주문 내역 확인
· 다크/라이트 테마와 다국어(한국어, 영어, 일본어, 중국어, 스페인어) 지원
· 관리자 화면에서 프로그램, 상품, 주문, 문의, 공지 등 모든 내용 관리

작은 회사나 1인 개발사가 자신의 작업물과 서비스를 소개하고 의뢰를 받는 사이트가 필요할 때 그대로 쓰거나 고쳐서 쓰기 좋습니다.
',
  2 => '
회원들이 글을 쓰고 댓글을 달며 서로 소통하는 커뮤니티 프로그램입니다. 현재 community.jedaeroweb.co.kr 에서 실제로 서비스 중입니다.

· 자유 이야기(토크), 질문과 답변, 블로그, 갤러리 게시판
· 구인구직, 장터 게시판
· 댓글, 태그, 공지사항
· 회원 가입과 소셜 로그인, 활동에 따른 포인트 적립 내역
· 관리자 화면에서 회원, 게시물, 카테고리 관리

동호회, 개발자 모임, 지역 커뮤니티처럼 회원끼리 정보를 나누는 사이트를 만들 때 바탕으로 쓰기 좋습니다.
',
  3 => '
인테리어나 각종 시공이 필요한 고객과 시공 업체를 연결하는 역경매 방식의 쇼핑몰 프로그램입니다.

고객이 원하는 시공 내용(공간, 평수, 층, 자재, 희망 일정 등)을 공고로 올리면 여러 업체가 가격과 조건을 제시해 입찰하고, 고객은 견적과 업체 정보, 포트폴리오, 후기를 비교해서 마음에 드는 입찰을 골라 진행합니다. 업체끼리 경쟁하기 때문에 고객은 좋은 조건의 업체를 쉽게 찾을 수 있습니다.

· 시공 공고 등록과 업체 입찰, 낙찰(입찰 선택)
· 업체 소개, 전문 분야, 포트폴리오, 시공 후기
· 자재 시뮬레이션, 예약, 메시지와 알림
· 업체용 포인트 충전과 결제, 상품 판매와 장바구니
· 블로그, 공지사항, FAQ, 문의하기
· 관리자 화면에서 회원, 업체, 공고, 입찰, 결제, 사이트 설정 관리

인테리어뿐 아니라 이사, 청소, 수리처럼 견적을 받아 진행하는 서비스라면 어디에나 응용할 수 있습니다.
',
  4 => '
회사나 가게, 단체, 개인을 소개하는 간단한 팜플릿형 홈페이지 프로그램입니다. 복잡한 기능 없이 소개, 홍보, 문의 받기에 꼭 필요한 기능만 담았습니다.

· 소개 페이지와 연혁
· 공지사항, 블로그, 갤러리
· 문의하기 (문의 분류별 접수)
· 관리자 화면에서 내용과 사진을 직접 수정

작은 가게나 단체의 홈페이지, 프로젝트 소개 페이지처럼 가볍고 빠르게 만들 사이트가 필요할 때 바로 쓸 수 있습니다.
',
  5 => '
특정 사안에 대해 온라인으로 서명을 받고, 참여자들이 함께 의견을 나누는 서명 운동 프로그램입니다.

방문자는 회원 가입으로 서명에 참여하고, 지금까지 몇 명이 서명했는지 바로 확인할 수 있습니다. 서명에 그치지 않고 관련 기사, 제보, 제안, 칭찬 게시판에서 의견을 주고받으며 참여자끼리 공감(추천)을 나눌 수 있습니다.

· 서명 참여와 서명자 수, 서명자 목록 공개
· 관련 기사, 제보, 제안, 칭찬 게시판과 댓글
· 공지사항, 자주 묻는 질문(FAQ), 갤러리
· 소셜 로그인
· 관리자 화면에서 회원과 게시물 관리

시민 서명 운동, 청원, 캠페인 사이트를 만들 때 바탕으로 쓰기 좋습니다.
',
  6 => '
카페, 매점, 작은 음식점처럼 소규모 매장을 위한 가볍고 단순한 주문, 관리 프로그램입니다. 비싸고 복잡한 POS 대신 꼭 필요한 기능만 담아 현장에서 바로 쓰기 쉽게 만들었습니다.

· 상품 분류와 상품(사진, 가격) 관리
· 주문 접수와 주문 내역, 결제 방법 관리
· 회원과 회원 그룹, 회원 유형 관리
· 회원 포인트 적립과 사용
· 여러 지점(매장) 관리와 지점별 설정
· 매출, 입출금 내역 관리와 관리자 권한 설정

학교나 회사 안의 매점, 동네 카페처럼 정해진 회원을 상대로 주문과 포인트를 관리하는 곳에 특히 잘 맞습니다.
',
  7 => '
상품을 등록하고 온라인으로 주문을 받는 쇼핑몰 프로그램입니다. 상품 진열부터 장바구니, 주문, 배송 상태 관리까지 쇼핑몰의 기본 기능만 담아 구조가 단순하고 고쳐 쓰기 쉽습니다.

· 상품 분류별 목록과 상품 상세 (사진, 가격, 재고, 품절 표시)
· 장바구니와 배송지를 입력하는 주문
· 주문 내역 확인과 결제 전 주문 취소
· 주문하면 재고가 자동으로 줄고, 취소하면 다시 복구
· 회원 가입, 정보 수정, 비밀번호 재설정
· 다크/라이트 테마와 9개 언어 화면 지원
· 관리자 화면에서 상품, 분류, 주문 상태(결제, 배송, 완료, 취소) 관리

온라인 결제(PG) 연동은 들어 있지 않아 입금을 확인한 뒤 관리자가 주문 상태를 바꾸는 방식으로 운영하며, 필요한 결제 수단은 붙여서 쓰면 됩니다. 작은 쇼핑몰을 시작하거나 자신만의 쇼핑몰을 개발할 때 바탕으로 쓰기 좋습니다.
',
  8 => '
문항을 등록하고 온라인으로 응답을 받는 설문조사 프로그램입니다.

· 분류별 문항 구성과 문항별 안내 설명
· 단일 선택, 복수 선택, 직접 입력 답변
· 답변에 따라 이어지는 하위 질문
· 사진을 넣은 답변 항목
· 회원별 응답 저장과 수정
· 관리자 화면에서 문항, 답변, 회원, 응답 내역 관리

고객 만족도 조사, 생활 습관 조사, 연구용 설문처럼 회원을 대상으로 체계적인 설문을 진행할 때 바탕으로 쓰기 좋습니다.
',
  9 => '
광고주의 광고를 등록해 관리하고, 회원에게는 광고를 본 만큼 포인트를 돌려주는 광고 관리 겸 리워드 광고(앱테크) 프로그램입니다.

회원은 광고를 보고 포인트를 모아 룰렛을 돌리거나, 포인트 상점에서 상품으로 바꾸거나, 현금전환을 신청할 수 있습니다. 광고 보상은 광고마다 한 번만 지급되고 룰렛 결과는 서버에서 정해집니다.

· 배너, 전화, 전면, 앱 설치 광고 등록과 노출 일정
· 관심사, 연령대, 성별, 지역 등 타겟 정보와 광고주, 목표 수량, 보상 포인트 설정
· 포인트 적립과 사용 내역, 현금전환 신청
· 확률과 하루 당첨 횟수를 정할 수 있는 룰렛, 연속 출석 선물이 있는 출석체크
· 재고와 주문을 관리하는 포인트 상점
· 다크/라이트 테마와 4개 언어(한국어, 영어, 일본어, 중국어) 회원 화면
· 관리자 화면에서 역할별 권한, 검색, CSV 내려받기, 통계, 로그인·작업 기록 관리

리워드 광고나 앱테크 서비스를 시작하거나, 자체 광고와 회원 포인트를 함께 운영하는 사이트를 만들 때 바탕으로 쓰기 좋습니다.
',
  10 => '
헬스장, 피트니스 센터에서 회원, 수강, 대여 등을 한 곳에서 관리하는 프로그램입니다.

· 회원 등록과 상담 기록, 방문 경로, 체중 기록
· 이용권, PT 등 수강 등록과 트레이너 배정
· 출석(체크인) 관리
· 락커, 운동복 대여 관리
· 상품 판매와 주문, 결제, 매출 분석
· 회원 대상 메시지 발송과 자주 쓰는 문구 저장
· 직원, 트레이너, 여러 지점 관리
· 운동 정보 안내와 공지사항

회원용 화면에서는 회원이 직접 이용권을 주문하고 자신의 이용 내역을 확인할 수 있습니다.
',
  11 => '
4차 이하 방정식을 입력하면 모든 실수해를 찾아 그래프에 표시하고, 대표적인 수치해석 방법들이 해를 찾아가는 과정을 단계별로 보여주는 계산기입니다. 현재 na.jedaeroweb.co.kr 에서 무료로 서비스 중입니다.

· x^4, 소수, 분수 등을 그대로 쓰는 방정식 입력과 계수로 입력
· 실수해와 함수 그래프 (끌어서 이동, 확대, 축소)
· 뉴턴-랩슨법, 할선법, 이분법, 가위치법의 계산 과정 단계별 보기
· 같은 해에 대해 네 가지 방법의 결과와 단계 수 비교
· 그래프를 클릭해 시작값, 구간을 바로 바꾸기
· 입력 기록, 다크/라이트 테마, 9개 언어 지원
· 풀이 원리 설명과 자주 묻는 질문(FAQ)

수치해석을 공부하는 학생이 방법별 차이와 수렴 과정을 눈으로 확인하거나, 방정식의 해를 빠르게 구할 때 쓰기 좋습니다.
',
  12 => '
컨베이어 벨트 위로 쏟아지는 택배를 제한 시간 안에 알맞은 RT(롤테이너)로 분류하는 무료 웹게임입니다. 물류센터 아르바이트와 택배 분류 작업의 긴장감을 그대로 체험해 볼 수 있습니다. 현재 sorter.jedaeroweb.co.kr 에서 서비스 중입니다.

플레이 방법
· 벨트 위의 택배를 끌어서 같은 번호의 RT에 넣습니다.
· 번호가 보이지 않는 택배(???)는 눌러서 번호를 확인합니다.
· 파손된 택배는 파손 RT, 잘못 들어온 택배는 오분류 RT에 넣습니다.
· 꽉 찬 RT는 내보내고 새 RT로 바꿉니다.
· 택배를 바닥에 떨어뜨리지 않고 퇴근 시간까지 버티면 다음 라인으로 넘어갑니다.

신입 교육부터 정규직까지 다섯 개 라인을 모두 통과해 보세요. 점수는 닉네임으로 등록해 오늘, 전체 순위를 겨룰 수 있고, 9개 언어를 지원합니다.
'
}

program_contents.each do |id, content|
  ProgramContent.create!(id: id, content: content)
end


ProgramCategoriesProgram.create!(:id=>1,:program_category_id=>1,:program_id=>1)
ProgramCategoriesProgram.create!(:id=>2,:program_category_id=>1,:program_id=>2)
ProgramCategoriesProgram.create!(:id=>3,:program_category_id=>1,:program_id=>3)
ProgramCategoriesProgram.create!(:id=>4,:program_category_id=>1,:program_id=>4)
ProgramCategoriesProgram.create!(:id=>5,:program_category_id=>1,:program_id=>5)
ProgramCategoriesProgram.create!(:id=>6,:program_category_id=>1,:program_id=>6)
ProgramCategoriesProgram.create!(:id=>7,:program_category_id=>1,:program_id=>7)
ProgramCategoriesProgram.create!(:id=>8,:program_category_id=>1,:program_id=>8)
ProgramCategoriesProgram.create!(:id=>9,:program_category_id=>1,:program_id=>9)
ProgramCategoriesProgram.create!(:id=>10,:program_category_id=>1,:program_id=>10)
ProgramCategoriesProgram.create!(:id=>11,:program_category_id=>9,:program_id=>11)
ProgramCategoriesProgram.create!(:id=>12,:program_category_id=>10,:program_id=>12)

ProgramLinkCategory.create!(:id=>1, :title=>'service')
ProgramLinkCategory.create!(:id=>2, :title=>'repository')
ProgramLinkCategory.create!(:id=>3, :title=>'download')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>1, :title=>'체험(현재 서비스 중)',:link=>'https://www.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>1, :title=>'github',:link=>'https://github.com/jedaeroweb/homepage')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>1, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/homepage/archive/refs/heads/main.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>2, :title=>'체험(현재 서비스 중)',:link=>'https://community.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>2, :title=>'github ',:link=>'https://github.com/jedaeroweb/community')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>2, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/community/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>3, :title=>'체험(데모)',:link=>'https://interior.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>3, :title=>'github ',:link=>'https://github.com/jedaeroweb/home_renovation')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>3, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/home_renovation/archive/refs/heads/main.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>4, :title=>'체험(데모)',:link=>'https://pamphlet.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>4, :title=>'github ',:link=>'https://github.com/jedaeroweb/pamphlet')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>4, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/pamphlet/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>5, :title=>'체험(현재 서비스 중)',:link=>'https://www.anti-kb.xyz')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>5, :title=>'github ',:link=>'https://github.com/jedaeroweb/signature_movement')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>5, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/signature_movement/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>6, :title=>'체험(데모)',:link=>'https://cafe.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>6, :title=>'github ',:link=>'https://github.com/jedaeroweb/cafe')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>6, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/cafe/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>7, :title=>'체험(현재 서비스 중)',:link=>'https://shopping.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>7, :title=>'github ',:link=>'https://github.com/jedaeroweb/shopping')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>7, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/shopping/archive/refs/heads/main.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>8, :title=>'체험(데모)',:link=>'https://survey.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>8, :title=>'github ',:link=>'https://github.com/jedaeroweb/survey')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>8, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/survey/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>9, :title=>'체험(데모)',:link=>'https://ad.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>9, :title=>'github ',:link=>'https://github.com/jedaeroweb/ad_manage')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>9, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/ad_manage/archive/refs/heads/main.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>10, :title=>'체험(데모)',:link=>'https://fitness.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>10, :title=>'github ',:link=>'https://github.com/jedaeroweb/fitness')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>10, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/fitness/archive/refs/heads/master.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>11, :title=>'체험(현재 서비스 중)',:link=>'https://na.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>11, :title=>'github ',:link=>'https://github.com/jedaeroweb/numerical_analysis_web')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>11, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/numerical_analysis_web/archive/refs/heads/main.zip')

ProgramLink.create!(:program_link_category_id=>1, :program_id=>12, :title=>'체험(현재 서비스 중)',:link=>'https://sorter.jedaeroweb.co.kr')
ProgramLink.create!(:program_link_category_id=>2, :program_id=>12, :title=>'github ',:link=>'https://github.com/jedaeroweb/parcel_sorter_web')
ProgramLink.create!(:program_link_category_id=>3, :program_id=>12, :title=>'다운로드',:link=>'https://github.com/jedaeroweb/parcel_sorter_web/archive/refs/heads/main.zip')






FaqCategory.create!(id: 1, title: '프로그램')
FaqCategory.create!(id: 2, title: '서비스')
FaqCategory.create!(id: 3, title: '기타')

Faq.create!(id: 1,:faq_category_id=>1, title: '프로그램은 어떤것 인가요?',content: 'Ruby on Rails를 이용하여 만들어진 프로그램들로 서버에 올리면 바로 멋진 웹사이트를 작동시킬수 있습니다.')
Faq.create!(id: 2,:faq_category_id=>1, title: '서버는 어떤것을 해야되나요?',content: '이곳의 프로그램은 서버는 어떤것이라도 상관없지만 웹호스팅 방식이 아닌 단독서버 또는 가상서버 방식이여야 웹사이트를 작동시킬수 있습니다')
Faq.create!(id: 3,:faq_category_id=>1, title: '설정, 설치는 어떻게 해야되나요?',content: '설치, 설정이 다소 어려울 수 있지만 여기를 보면서 따라하면 누구라도 설치, 설정을 완료할 수 있습니다.  또한 이 과정이 힘들거나 투입할 노력-시간이 없다면 서비스 신청을 하시면 바로 처리 가능합니다')
Faq.create!(id: 4,:faq_category_id=>2, title: '신규 제작도 해주나요?',content: '이곳의 프로그램을 수정하는 사이트라면 물론 가능하고 그 밖에 어떤 형태의 웹사이트가 필요한지 말씀해주시면 최대한 상담, 제작해드립니다')
Faq.create!(id: 5,:faq_category_id=>2, title: '기존에 있는 프로그램 유지보수가 필요한데 가능한가요?',content: '이곳의 프로그램을 수정하는 사이트라면 물론 가능하고 그 밖에 어떤 형태의 웹사이트라도 유지보수 서비스를 제공하고 있습니다')
Faq.create!(id: 6,:faq_category_id=>3, title: '반응형웹도 되나요?',content: '이곳의 프로그램들은 기본적으로 반응형을 지원합니다')
Faq.create!(id: 7,:faq_category_id=>3 ,title: '앱개발도 가능한가요?',content: '앱은 반응형이므로 이를 감싸는 형태의 하이브리드 앱으로 제작하며 마켓에 올려드리는 서비스가 있습니다')


# 다국어 번역 (db/seeds/translations.rb)
load Rails.root.join("db", "seeds", "translations.rb")
load Rails.root.join('db', 'seeds', 'product_descriptions.rb')
load Rails.root.join('db', 'seeds', 'program_screenshots.rb')

# PostgreSQL은 id를 직접 넣으면 자동 번호가 따라오지 않아, 다음 등록 때 id가 겹친다. 마지막 id 다음으로 맞춘다.
connection = ActiveRecord::Base.connection
connection.tables.each { |table| connection.reset_pk_sequence!(table) } if connection.adapter_name == 'PostgreSQL'
