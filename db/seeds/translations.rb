# 다국어 번역 데이터 (en / ja / zh-CN / es)
#
# - db:seed 마지막에 함께 실행된다.
# - 운영 서버처럼 데이터가 이미 있는 곳에서는 이 파일만 따로 실행한다:
#     bin/rails db:seed:translations
#   기존 레코드를 찾아 번역만 추가/갱신하므로 여러 번 실행해도 된다.
#   (레코드 id는 db/seeds.rb 기준. 없는 id가 있으면 전체가 롤백된다)

# 블록 안은 가독성과 여러 줄 문자열 보존을 위해 들여쓰지 않는다
ActiveRecord::Base.transaction do

I18n.locale = :en

faq_category1=FaqCategory.find(1)
faq_category1.title='Programs'
faq_category1.save!

faq_category2=FaqCategory.find(2)
faq_category2.title='Services'
faq_category2.save!

faq_category3=FaqCategory.find(3)
faq_category3.title='Etc'
faq_category3.save!




I18n.locale = :'zh-CN'

faq_category1=FaqCategory.find(1)
faq_category1.title='程式'
faq_category1.save!

faq_category2=FaqCategory.find(2)
faq_category2.title='服务'
faq_category2.save!

faq_category3=FaqCategory.find(3)
faq_category3.title='其他'
faq_category3.save!




I18n.locale = :ja

faq_category1=FaqCategory.find(1)
faq_category1.title='プログラム'
faq_category1.save!

faq_category2=FaqCategory.find(2)
faq_category2.title='サービス'
faq_category2.save!

faq_category3=FaqCategory.find(3)
faq_category3.title='その他'
faq_category3.save!




I18n.locale = :es

faq_category1=FaqCategory.find(1)
faq_category1.title='Programas'
faq_category1.save!

faq_category2=FaqCategory.find(2)
faq_category2.title='Servicios'
faq_category2.save!

faq_category3=FaqCategory.find(3)
faq_category3.title='Otros'
faq_category3.save!



# ------------------------------------------------------------
# FAQ 다국어
# title: globalize 번역, 본문: content_en / content_zh_cn (ActionText)
# ------------------------------------------------------------
I18n.locale = :en

faq_en = {
  1 => ['What kind of programs are these?', 'They are built with Ruby on Rails. Upload them to a server and you have a great-looking website running right away.'],
  2 => ['What kind of server do I need?', 'Any server will do, but it must be a dedicated or virtual server (not shared web hosting) to run the website.'],
  3 => ['How do I install and configure it?', 'Installation and configuration can be a little tricky, but anyone can finish it by following the guide here. If it is too hard or you do not have the time, just request our service and we will take care of it right away.'],
  4 => ['Do you build new websites too?', 'Of course, if it is a site based on one of our programs. For any other kind of website, tell us what you need and we will consult with you and build it as best we can.'],
  5 => ['I need maintenance for an existing program. Can you help?', 'Of course, if it is a site based on one of our programs, and we also provide maintenance for any other kind of website.'],
  6 => ['Are the programs responsive?', 'Yes. All programs here support responsive layouts by default.'],
  7 => ['Can you develop apps too?', 'Since the sites are responsive, we build hybrid apps that wrap them, and we also offer a service to publish them on the app stores.']
}

faq_en.each do |id, (title, content)|
  faq = Faq.find(id)
  faq.title = title
  faq.content_en = content
  faq.save!
end

I18n.locale = :'zh-CN'

faq_zh = {
  1 => ['这些是什么样的程序？', '这些程序使用 Ruby on Rails 开发，上传到服务器即可立即运行一个漂亮的网站。'],
  2 => ['需要什么样的服务器？', '任何服务器都可以，但必须是独立服务器或虚拟服务器，而不是虚拟主机（网站托管），才能运行网站。'],
  3 => ['如何安装和设置？', '安装和设置可能有些难度，但只要按照这里的说明操作，任何人都能完成。如果觉得困难或没有时间，申请服务后我们可以立即为您处理。'],
  4 => ['也可以制作新网站吗？', '如果是基于这里的程序修改的网站当然可以。其他任何形式的网站，告诉我们您的需求，我们会尽力为您咨询和制作。'],
  5 => ['现有程序需要维护，可以吗？', '如果是基于这里的程序修改的网站当然可以，其他任何形式的网站我们也提供维护服务。'],
  6 => ['支持响应式网页吗？', '支持。这里的程序默认都支持响应式布局。'],
  7 => ['也可以开发应用吗？', '由于网站是响应式的，我们会将其封装制作成混合应用，并提供上架应用商店的服务。']
}

faq_zh.each do |id, (title, content)|
  faq = Faq.find(id)
  faq.title = title
  faq.content_zh_cn = content
  faq.save!
end

I18n.locale = :ja

faq_ja = {
  1 => ['どのようなプログラムですか?', 'Ruby on Rails で作られたプログラムで、サーバーにアップロードするだけで素敵なウェブサイトをすぐに動かせます。'],
  2 => ['サーバーは何を用意すればいいですか?', 'サーバーの種類は問いませんが、ウェブサイトを動かすには共用レンタルサーバー(Webホスティング)ではなく、専用サーバーまたは仮想サーバー(VPS)が必要です。'],
  3 => ['インストールや設定はどうすればいいですか?', 'インストールや設定は少し難しいかもしれませんが、こちらの説明に沿って進めれば誰でも完了できます。手間がかかる場合や時間がない場合は、サービスをお申し込みいただければすぐに対応いたします。'],
  4 => ['新規制作もお願いできますか?', 'こちらのプログラムをもとにしたサイトであればもちろん可能です。そのほかどのようなウェブサイトが必要かお知らせいただければ、できる限りご相談・制作いたします。'],
  5 => ['既存プログラムの保守をお願いできますか?', 'こちらのプログラムをもとにしたサイトであればもちろん可能で、そのほかどのような形のウェブサイトでも保守サービスを提供しています。'],
  6 => ['レスポンシブWebにも対応していますか?', 'はい。こちらのプログラムは基本的にレスポンシブに対応しています。'],
  7 => ['アプリ開発もできますか?', 'サイトがレスポンシブなので、それを包むハイブリッドアプリとして制作し、ストアへの公開までお手伝いするサービスがあります。']
}

faq_ja.each do |id, (title, content)|
  faq = Faq.find(id)
  faq.title = title
  faq.content_ja = content
  faq.save!
end

I18n.locale = :es

faq_es = {
  1 => ['¿Qué tipo de programas son?', 'Están hechos con Ruby on Rails. Súbelos a un servidor y tendrás al instante un sitio web con muy buen aspecto funcionando.'],
  2 => ['¿Qué servidor necesito?', 'Sirve cualquier servidor, pero para ejecutar el sitio web debe ser un servidor dedicado o virtual (no un alojamiento web compartido).'],
  3 => ['¿Cómo lo instalo y lo configuro?', 'La instalación y la configuración pueden ser algo complicadas, pero cualquiera puede terminarlas siguiendo la guía de aquí. Si te resulta demasiado difícil o no tienes tiempo, solicita nuestro servicio y nos encargaremos enseguida.'],
  4 => ['¿También creáis sitios web nuevos?', 'Por supuesto, si se trata de un sitio basado en uno de nuestros programas. Para cualquier otro tipo de sitio web, cuéntanos lo que necesitas y te asesoraremos y lo crearemos lo mejor posible.'],
  5 => ['Necesito mantenimiento para un programa existente. ¿Podéis ayudarme?', 'Por supuesto, si se trata de un sitio basado en uno de nuestros programas, y también ofrecemos mantenimiento para cualquier otro tipo de sitio web.'],
  6 => ['¿Los programas son adaptables (responsive)?', 'Sí. Todos los programas de aquí son adaptables por defecto.'],
  7 => ['¿También desarrolláis apps?', 'Como los sitios son adaptables, creamos apps híbridas que los envuelven y también ofrecemos un servicio para publicarlas en las tiendas de apps.']
}

faq_es.each do |id, (title, content)|
  faq = Faq.find(id)
  faq.title = title
  faq.content_es = content
  faq.save!
end



# ------------------------------------------------------------
# 프로그램 다국어 (globalize: 제목/설명, 상세 본문, 링크 이름)
# ------------------------------------------------------------
# 프로그램별 [제목, 목록 설명, 상세 본문]. 본문이 없는 프로그램은 nil
# 본문은 db/seeds.rb 의 program_contents 와 같은 형식 (빈 줄 = 문단, 줄바꿈 = <br>)
program_translations = {
  en: {
    1 => ['Jedaeroweb Homepage', 'The Jedaeroweb homepage you are looking at right now. A company website that introduces the company, its programs and services and takes orders online, with dark/light themes and multiple languages.', '
This is the source of the Jedaeroweb homepage you are looking at right now. It is a company homepage program that introduces the company, its programs and services, and can even take orders online.

· Company introduction, notices, frequently asked questions (FAQ), inquiries
· Program list and detailed introductions (screenshots, live demos, GitHub and download links)
· Service (product) list, online ordering and order history
· Dark/light themes and multiple languages (Korean, English, Japanese, Chinese, Spanish)
· An admin area to manage everything: programs, products, orders, inquiries, notices and more

It is a good fit, as is or with your own changes, when a small company or a solo developer needs a site to present their work and services and receive requests.
'],
    2 => ['Jedaeroweb Community', 'A member community program with talk, Q&A, blog, gallery, job and marketplace boards. It supports social login and activity points, and is running as a real service.', '
A community program where members write posts, leave comments and talk with each other. It is currently running as a real service at community.jedaeroweb.co.kr.

· Free talk, questions and answers, blog and gallery boards
· Job board and marketplace boards
· Comments, tags and notices
· Sign-up, social login and a history of points earned through activity
· An admin area to manage members, posts and categories

It makes a good base for sites where members share information, such as clubs, developer groups and local communities.
'],
    3 => ['Reverse Auction Mall', 'Customers post the work they need, several contractors bid, and the customer compares quotes, portfolios and reviews to pick the one they like. A reverse auction shopping mall program.', '
A reverse auction shopping mall program that connects customers who need interior or other construction work with contractors.

When a customer posts the work they want (space, size, floor, materials, preferred schedule and so on), several contractors bid with their prices and terms. The customer compares the quotes, contractor information, portfolios and reviews, and picks the bid they like. Because contractors compete with each other, customers can easily find one with good terms.

· Posting jobs, contractor bidding and awarding (choosing a bid)
· Contractor profiles, specialties, portfolios and reviews
· Material simulation, reservations, messages and notifications
· Point top-ups and payments for contractors, product sales and a shopping cart
· Blog, notices, FAQ and inquiries
· An admin area to manage members, contractors, jobs, bids, payments and site settings

Beyond interior work, it can be used for any service that runs on quotes, such as moving, cleaning and repairs.
'],
    4 => ['Simple Pamphlet', 'A simple pamphlet-style homepage for introducing a company, shop or organization. It has only the essentials, such as an introduction, history, notices, a gallery and inquiries, so you can build a site quickly.', '
A simple pamphlet-style homepage program for introducing a company, shop, organization or person. It leaves out complex features and includes only what you really need for introductions, promotion and receiving inquiries.

· Introduction page and history
· Notices, blog and gallery
· Inquiries (received by inquiry type)
· An admin area where you edit the text and photos yourself

You can use it right away when you need a light, quickly built site, such as a homepage for a small shop or organization or a project introduction page.
'],
    5 => ['Signature Campaign', 'A campaign program that collects signatures online on an issue and shows the number of signers right away. Participants can share opinions on the news, tips and proposal boards.', '
A signature campaign program that collects signatures online on a specific issue and lets participants share their opinions together.

Visitors sign up as members to add their signature, and can see right away how many people have signed so far. It goes beyond signatures: on the news, tips, proposals and praise boards, participants exchange opinions and show agreement (recommendations) with each other.

· Signing, the number of signers and a public list of signers
· News, tips, proposals and praise boards with comments
· Notices, frequently asked questions (FAQ) and a gallery
· Social login
· An admin area to manage members and posts

It makes a good base for citizen signature campaigns, petitions and campaign sites.
'],
    6 => ['Cafe (Shop) Orders & Management', 'An ordering and management program for small stores such as cafes and shops. Manage products, orders, member points, multiple branches and sales with just the essentials, without a complex POS.', '
A light and simple ordering and management program for small stores such as cafes, shops and small restaurants. Instead of an expensive and complicated POS, it includes only the features you really need, so it is easy to use on site right away.

· Product categories and products (photos, prices)
· Taking orders, order history and payment methods
· Members, member groups and member types
· Earning and using member points
· Multiple branches (stores) and per-branch settings
· Sales and deposit/withdrawal records, and admin permissions

It fits especially well where orders and points are managed for a fixed set of members, such as a shop inside a school or company, or a neighborhood cafe.
'],
    7 => ['Online Shop', 'A shopping mall program for listing products and selling them online.', '
An online shop program for listing products and taking orders online. It covers just the basics of a shop, from product display to cart, orders and delivery status, so its structure is simple and easy to modify.

· Product lists by category and product pages (photo, price, stock, sold-out label)
· Shopping cart and checkout with a delivery address
· Order history, and cancellation before payment
· Stock goes down automatically with each order and is restored on cancellation
· Member sign-up, profile editing and password reset
· Dark/light themes and screens in 9 languages
· Admin pages for managing products, categories and order status (paid, shipped, delivered, canceled)

Online payment gateway integration is not included: the administrator confirms the payment and then changes the order status, and you can add the payment methods you need. It makes a good base for starting a small shop or developing your own.
'],
    8 => ['Online Survey', 'A program for running surveys online. It supports single and multiple choice, free-text answers and follow-up questions based on the answer, and responses can be checked on the admin pages.', '
A survey program for registering questions and collecting responses online.

· Questions grouped by category, with guidance for each question
· Single choice, multiple choice and free-text answers
· Follow-up questions based on the chosen answer
· Answer options with photos
· Responses saved per member, which members can edit
· Admin pages for managing questions, answers, members and responses

It makes a good base for running structured surveys with members, such as customer satisfaction, lifestyle and research surveys.
'],
    9 => ['Ad Management & Rewarded Ads', 'A rewarded advertising program: register ads with schedules and target audiences, and members earn points for viewing them. Points can be spent on the roulette, in the point store or as a cash-out, and everything is managed on the admin pages.', '
An ad management and rewarded advertising (get-paid-to) program where you register and manage advertisers\' ads and give points back to members for viewing them.

Members collect points by viewing ads and can spin the roulette, exchange points for goods in the point store, or request a cash-out. Each ad pays its reward only once per member, and roulette results are decided on the server.

· Banner, call, full-screen and app-install ads with display schedules
· Targeting data such as interests, age group, gender and region, plus advertisers, target quantities and reward points
· Point earning and spending history, and cash-out requests
· A roulette with configurable odds and daily win limits, and an attendance check with gifts for consecutive days
· A point store with stock and order management
· Dark/light themes and member pages in 4 languages (Korean, English, Japanese, Chinese)
· Admin pages (in Korean) with role-based permissions, search, CSV download, statistics, and login and action logs

It makes a good base for starting a rewarded ads service, or for building a site that runs its own ads together with member points.
'],
    10 => ['Gym Management', 'A program that manages everything at a gym or fitness center in one place: member sign-up and consultations, passes, PT classes, attendance, locker and clothing rentals, product sales and revenue.', '
A program that manages members, classes, rentals and more at a gym or fitness center, all in one place.

· Member registration, consultation notes, referral sources and weight records
· Class registration such as passes and PT, and trainer assignment
· Attendance (check-in)
· Locker and workout clothing rentals
· Product sales, orders, payments and revenue analysis
· Sending messages to members and saving frequently used phrases
· Staff, trainers and multiple branches
· Exercise information and notices

On the member pages, members can order passes themselves and check their own usage history.
'],
    11 => ['Numerical Analysis Calculator', 'A free calculator that finds all real roots of equations up to degree 4, draws the graph, and compares step by step how the Newton-Raphson, secant, bisection and false position methods reach the roots.', '
Enter an equation of degree 4 or lower and this calculator finds all its real roots, marks them on a graph, and shows step by step how the major numerical analysis methods approach each root. It is currently available for free at na.jedaeroweb.co.kr.

· Enter equations as you would write them (x^4, decimals, fractions) or by coefficients
· Real roots and the function graph (drag to move, zoom in and out)
· Step-by-step calculations for the Newton-Raphson, secant, bisection and false position methods
· Compare the results and step counts of the four methods for the same root
· Click the graph to change the starting value or interval right away
· Input history, dark/light themes and 9 languages
· Explanations of how the methods work and frequently asked questions (FAQ)

It is useful for students of numerical analysis who want to see the differences between methods and how they converge, or for anyone who needs the roots of an equation quickly.
'],
    12 => ['Parcel Sorting Puzzle', 'A free web game where you sort the parcels pouring down a conveyor belt into the right RT before time runs out. Clear all five lines and compete for the rankings with your nickname.', '
A free web game where you sort the parcels pouring down a conveyor belt into the right RT (roll container) before time runs out. Experience the tension of a logistics center part-time job and parcel sorting work just as it is. It is currently running at sorter.jedaeroweb.co.kr.

How to play
· Drag each parcel on the belt into the RT with the same number.
· Tap parcels whose number is hidden (???) to reveal it.
· Put damaged parcels in the damaged RT and parcels that came to the wrong place in the missort RT.
· Send out full RTs and replace them with new ones.
· Hold out until the end of the shift without dropping any parcels on the floor to move on to the next line.

Try to clear all five lines, from new-hire training to full-time staff. Register your score with a nickname to compete in the daily and all-time rankings. The game supports 9 languages.
']
  },
  ja: {
    1 => ['Jedaeroweb ホームページ', 'いまご覧いただいている Jedaeroweb のホームページです。会社とプログラム、サービスを紹介し、オンライン注文まで受け付けられる会社ホームページプログラムで、ダーク/ライトテーマと多言語に対応しています。', '
いまご覧いただいている Jedaeroweb ホームページのソースです。会社紹介とあわせてプログラムやサービスを紹介し、オンラインで注文まで受け付けられる会社ホームページプログラムです。

· 会社紹介、お知らせ、よくある質問(FAQ)、お問い合わせ
· プログラム一覧と詳しい紹介(スクリーンショット、体験、GitHub、ダウンロードリンク)
· サービス(商品)一覧とオンライン注文、注文履歴の確認
· ダーク/ライトテーマと多言語(韓国語、英語、日本語、中国語、スペイン語)対応
· 管理画面でプログラム、商品、注文、お問い合わせ、お知らせなどすべての内容を管理

小さな会社や個人開発者が自分の制作物やサービスを紹介し、依頼を受けるサイトが必要なときに、そのまま使うことも、手を加えて使うこともできます。
'],
    2 => ['Jedaeroweb コミュニティ', 'フリートーク、Q&A、ブログ、ギャラリー、求人、フリーマーケットの掲示板を備えた会員コミュニティプログラムです。ソーシャルログインとポイント付与に対応し、実際に運営中です。', '
会員が投稿やコメントをしながら交流するコミュニティプログラムです。現在 community.jedaeroweb.co.kr で実際にサービスしています。

· フリートーク、質問と回答、ブログ、ギャラリーの掲示板
· 求人・求職、フリーマーケットの掲示板
· コメント、タグ、お知らせ
· 会員登録とソーシャルログイン、活動に応じたポイント履歴
· 管理画面で会員、投稿、カテゴリーを管理

同好会、開発者の集まり、地域コミュニティのように、会員同士で情報を共有するサイトを作るときのベースに適しています。
'],
    3 => ['逆オークションモール', 'お客様が希望する施工内容を公告すると複数の業者が入札し、お客様が見積もりやポートフォリオ、口コミを比べて気に入った業者を選んで進める逆オークション型のショッピングモールプログラムです。', '
インテリアなどの施工を希望するお客様と施工業者をつなぐ、逆オークション方式のショッピングモールプログラムです。

お客様が希望する施工内容(空間、広さ、階、資材、希望日程など)を公告として掲載すると、複数の業者が価格と条件を提示して入札します。お客様は見積もり、業者情報、ポートフォリオ、口コミを比較して、気に入った入札を選んで進めます。業者同士が競い合うので、お客様は良い条件の業者を簡単に見つけられます。

· 施工公告の登録と業者の入札、落札(入札の選択)
· 業者紹介、専門分野、ポートフォリオ、施工後の口コミ
· 資材シミュレーション、予約、メッセージと通知
· 業者向けポイントのチャージと決済、商品販売とカート
· ブログ、お知らせ、FAQ、お問い合わせ
· 管理画面で会員、業者、公告、入札、決済、サイト設定を管理

インテリアだけでなく、引っ越し、清掃、修理のように見積もりを取って進めるサービスなら、どこにでも応用できます。
'],
    4 => ['シンプル紹介パンフレット', '会社やお店、団体を紹介するシンプルなパンフレット型ホームページです。紹介、沿革、お知らせ、ギャラリー、お問い合わせなど必要な機能だけを備え、軽く素早くサイトを作れます。', '
会社やお店、団体、個人を紹介するシンプルなパンフレット型のホームページプログラムです。複雑な機能はなく、紹介、宣伝、お問い合わせの受付に本当に必要な機能だけを備えています。

· 紹介ページと沿革
· お知らせ、ブログ、ギャラリー
· お問い合わせ(種類別に受付)
· 管理画面で内容や写真を直接修正

小さなお店や団体のホームページ、プロジェクト紹介ページのように、軽く素早く作りたいサイトが必要なときにすぐ使えます。
'],
    5 => ['署名集め', '特定のテーマについてオンラインで署名を集め、署名者数をすぐに表示する署名運動プログラムです。関連記事、情報提供、提案の掲示板で参加者同士が意見を交わせます。', '
特定のテーマについてオンラインで署名を集め、参加者が一緒に意見を交わす署名運動プログラムです。

訪問者は会員登録して署名に参加し、これまでに何人が署名したかをすぐに確認できます。署名だけで終わらず、関連記事、情報提供、提案、称賛の掲示板で意見をやり取りし、参加者同士で共感(推薦)を伝え合えます。

· 署名への参加と署名者数、署名者一覧の公開
· 関連記事、情報提供、提案、称賛の掲示板とコメント
· お知らせ、よくある質問(FAQ)、ギャラリー
· ソーシャルログイン
· 管理画面で会員と投稿を管理

市民の署名運動、請願、キャンペーンサイトを作るときのベースに適しています。
'],
    6 => ['カフェ(売店)注文・管理', 'カフェや売店のような小規模店舗向けの注文・管理プログラムです。商品と注文、会員ポイント、複数店舗、売上まで、複雑なPOSなしで必要な機能だけで管理できます。', '
カフェ、売店、小さな飲食店のような小規模店舗向けの、軽くてシンプルな注文・管理プログラムです。高価で複雑なPOSの代わりに本当に必要な機能だけを備え、現場ですぐに使いやすく作りました。

· 商品カテゴリーと商品(写真、価格)の管理
· 注文の受付と注文履歴、支払い方法の管理
· 会員と会員グループ、会員タイプの管理
· 会員ポイントの付与と利用
· 複数店舗の管理と店舗ごとの設定
· 売上、入出金履歴の管理と管理者権限の設定

学校や会社の中の売店、町のカフェのように、決まった会員を相手に注文とポイントを管理するところに特に向いています。
'],
    7 => ['ショッピングモール', '商品を登録してオンラインで販売するショッピングモールプログラムです。', '
商品を登録してオンラインで注文を受け付けるショッピングモールプログラムです。商品の陳列からカート、注文、配送状況の管理まで基本機能だけに絞っているため、構造がシンプルでカスタマイズしやすくなっています。

· カテゴリー別の商品一覧と商品詳細(写真、価格、在庫、売り切れ表示)
· カートと、配送先を入力する注文
· 注文履歴の確認と、支払い前の注文キャンセル
· 注文すると在庫が自動で減り、キャンセルすると元に戻る
· 会員登録、情報の変更、パスワードの再設定
· ダーク/ライトテーマと9言語の画面表示に対応
· 管理画面で商品、カテゴリー、注文状況(支払い、発送、完了、キャンセル)を管理

オンライン決済との連携は含まれていないため、入金を確認してから管理者が注文状況を変更する形で運営します。必要な決済手段は追加してご利用ください。小さなショップを始めるときや、独自のショップを開発するときの土台として便利です。
'],
    8 => ['アンケート調査', '設問を登録してオンラインでアンケートを実施するプログラムです。単一・複数選択、自由入力、回答に応じた追加質問に対応し、回答は管理画面で確認できます。', '
設問を登録し、オンラインで回答を集めるアンケート調査プログラムです。

· 分類ごとの設問構成と設問別の案内文
· 単一選択、複数選択、自由入力の回答
· 回答に応じて続く追加質問
· 写真付きの回答項目
· 会員ごとの回答の保存と修正
· 管理画面で設問、回答項目、会員、回答履歴を管理

顧客満足度調査、生活習慣調査、研究用アンケートなど、会員を対象に体系的な調査を行うときの土台として便利です。
'],
    9 => ['広告管理・リワード広告', '広告を登録して日程と対象を決めて配信し、会員は広告を見てポイントを受け取るリワード広告プログラムです。貯めたポイントはルーレット、ポイントショップ、現金交換に使え、すべて管理画面で管理します。', '
広告主の広告を登録・管理し、会員には広告を見た分だけポイントを還元する、広告管理兼リワード広告(ポイ活)プログラムです。

会員は広告を見てポイントを貯め、ルーレットを回したり、ポイントショップで商品と交換したり、現金への交換を申請したりできます。広告の報酬は広告ごとに1回だけ支給され、ルーレットの結果はサーバー側で決まります。

· バナー、電話、全画面、アプリインストール広告の登録と配信日程
· 興味関心、年齢層、性別、地域などのターゲット情報と、広告主、目標数量、報酬ポイントの設定
· ポイントの獲得・利用履歴、現金交換の申請
· 確率と1日の当選回数を設定できるルーレット、連続出席のプレゼントがある出席チェック
· 在庫と注文を管理するポイントショップ
· ダーク/ライトテーマと4言語(韓国語、英語、日本語、中国語)の会員画面
· 管理画面(韓国語)で役割別の権限、検索、CSVダウンロード、統計、ログイン・操作履歴を管理

リワード広告やポイ活サービスを始めるとき、または自社広告と会員ポイントを一緒に運営するサイトを作るときの土台として便利です。
'],
    10 => ['ジム管理', 'ジムやフィットネスセンターで、会員登録と相談、利用券、PT受講、出席、ロッカーやウェアのレンタル、商品販売と売上までを一か所で管理するプログラムです。', '
ジムやフィットネスセンターで、会員、受講、レンタルなどを一か所で管理するプログラムです。

· 会員登録と相談記録、来店経路、体重記録
· 利用券、PTなどの受講登録とトレーナーの割り当て
· 出席(チェックイン)管理
· ロッカー、ウェアのレンタル管理
· 商品販売と注文、決済、売上分析
· 会員へのメッセージ送信とよく使う文面の保存
· スタッフ、トレーナー、複数店舗の管理
· 運動情報の案内とお知らせ

会員用の画面では、会員が自分で利用券を注文し、自分の利用履歴を確認できます。
'],
    11 => ['数値解析計算機', '4次以下の方程式の実数解をすべて求めてグラフで表示し、ニュートン・ラフソン法、割線法、二分法、はさみうち法が解に近づく過程を段階ごとに比較できる無料の計算機です。', '
4次以下の方程式を入力すると、すべての実数解を求めてグラフに表示し、代表的な数値解析の手法が解に近づいていく過程を段階ごとに見せてくれる計算機です。現在 na.jedaeroweb.co.kr で無料で提供しています。

· x^4、小数、分数などをそのまま書く方程式入力と係数入力
· 実数解と関数のグラフ(ドラッグで移動、拡大、縮小)
· ニュートン・ラフソン法、割線法、二分法、はさみうち法の計算過程を段階ごとに表示
· 同じ解に対する4つの手法の結果とステップ数の比較
· グラフをクリックして初期値や区間をすぐに変更
· 入力履歴、ダーク/ライトテーマ、9言語対応
· 解法の原理の説明とよくある質問(FAQ)

数値解析を学ぶ学生が手法ごとの違いや収束の過程を目で確かめたり、方程式の解をすばやく求めたりするのに便利です。
'],
    12 => ['宅配仕分けパズル', 'ベルトコンベアから次々と流れてくる荷物を、制限時間内に正しいRTへ仕分ける無料のWebゲームです。5つのラインをクリアして、ニックネームでランキングを競いましょう。', '
ベルトコンベアから次々と流れてくる荷物を、制限時間内に正しいRT(ロールボックスパレット)へ仕分ける無料のWebゲームです。物流センターのアルバイトや宅配仕分け作業の緊張感をそのまま体験できます。現在 sorter.jedaeroweb.co.kr で提供しています。

遊び方
· ベルトの上の荷物をドラッグして、同じ番号のRTに入れます。
· 番号が見えない荷物(???)は、タップして番号を確認します。
· 破損した荷物は破損RTへ、誤って届いた荷物は誤仕分けRTへ入れます。
· いっぱいになったRTは送り出して、新しいRTに替えます。
· 荷物を床に落とさずに退勤時間まで耐えれば、次のラインに進めます。

新人研修から正社員まで、5つのラインすべての突破に挑戦してください。スコアはニックネームで登録して今日と総合のランキングを競え、9言語に対応しています。
']
  },
  'zh-CN': {
    1 => ['正确网主页', '您正在浏览的正确网主页。可以介绍公司、程序和服务，并在线接收订单的公司主页程序，支持深色/浅色主题和多语言。', '
这是您正在浏览的正确网主页的源代码。它是一个公司主页程序，在介绍公司的同时介绍程序和服务，还可以在线接收订单。

· 公司介绍、公告、常见问题(FAQ)、咨询
· 程序列表与详细介绍(截图、体验、GitHub、下载链接)
· 服务(商品)列表、在线下单与订单记录查询
· 支持深色/浅色主题和多语言(韩语、英语、日语、中文、西班牙语)
· 在管理后台管理程序、商品、订单、咨询、公告等所有内容

当小公司或独立开发者需要一个展示自己作品和服务、接受委托的网站时，可以直接使用，也可以修改后使用。
'],
    2 => ['正确网社区', '拥有自由交流、问答、博客、图库、招聘求职和二手市场版块的会员社区程序。支持社交登录和积分，目前正在实际运营。', '
会员之间发帖、评论、互相交流的社区程序。目前正在 community.jedaeroweb.co.kr 实际运营。

· 自由交流、问答、博客、图库版块
· 招聘求职、二手市场版块
· 评论、标签、公告
· 会员注册与社交登录、按活动累积的积分记录
· 在管理后台管理会员、帖子和分类

适合作为兴趣小组、开发者社群、地区社区等会员之间分享信息的网站的基础。
'],
    3 => ['反向拍卖商城', '客户发布所需的施工内容后，多家商家参与竞标，客户比较报价、作品集和评价，选择满意的商家进行的反向拍卖商城程序。', '
连接需要室内装修等施工的客户与施工商家的反向拍卖式商城程序。

客户把想要的施工内容(空间、面积、楼层、材料、期望日程等)发布为公告后，多家商家提出价格和条件参与竞标。客户比较报价、商家信息、作品集和评价，选择满意的竞标进行。由于商家之间相互竞争，客户可以轻松找到条件优惠的商家。

· 发布施工公告、商家竞标与中标(选择竞标)
· 商家介绍、专业领域、作品集、施工评价
· 材料模拟、预约、消息与通知
· 商家积分充值与支付、商品销售与购物车
· 博客、公告、常见问题(FAQ)、咨询
· 在管理后台管理会员、商家、公告、竞标、支付和网站设置

不仅是室内装修，搬家、清洁、维修等先报价再进行的服务都可以应用。
'],
    4 => ['简易宣传册', '介绍公司、店铺、团体的简易宣传册式主页。只包含介绍、沿革、公告、图库、咨询等必需功能，可以轻松快速地建好网站。', '
介绍公司、店铺、团体或个人的简易宣传册式主页程序。没有复杂的功能，只包含介绍、宣传和接收咨询真正需要的功能。

· 介绍页面与沿革
· 公告、博客、图库
· 咨询(按咨询类别接收)
· 在管理后台直接修改内容和照片

当需要小店铺或团体的主页、项目介绍页面这类轻便、能快速建好的网站时，可以马上使用。
'],
    5 => ['签名征集', '针对特定事项在线征集签名，并即时显示签名人数的签名运动程序。参与者可以在相关报道、爆料、建议版块中交流意见。', '
针对特定事项在线征集签名，让参与者一起交流意见的签名运动程序。

访客注册会员后即可参与签名，并能立即看到目前已有多少人签名。不止于签名，参与者还可以在相关报道、爆料、建议、表扬版块中交流意见，互相表达认同(推荐)。

· 参与签名、签名人数与签名者名单公开
· 相关报道、爆料、建议、表扬版块与评论
· 公告、常见问题(FAQ)、图库
· 社交登录
· 在管理后台管理会员和帖子

适合作为市民签名运动、请愿、宣传活动网站的基础。
'],
    6 => ['咖啡厅（小卖部）点单与管理', '面向咖啡厅、小卖部等小型门店的点单与管理程序。无需复杂的POS，只用必需的功能管理商品、订单、会员积分、多家门店和销售额。', '
面向咖啡厅、小卖部、小餐馆等小型门店的轻便简单的点单与管理程序。取代昂贵复杂的POS，只包含真正需要的功能，在现场可以马上轻松使用。

· 商品分类与商品(照片、价格)管理
· 接单、订单记录与支付方式管理
· 会员、会员组与会员类型管理
· 会员积分的累积与使用
· 多家门店管理与各门店设置
· 销售额、收支记录管理与管理员权限设置

特别适合学校或公司内部的小卖部、社区咖啡厅这类面向固定会员管理订单和积分的场所。
'],
    7 => ['购物商城', '登记商品并在线销售的购物商城程序。', '
登记商品并在线接收订单的购物商城程序。从商品展示到购物车、订单和配送状态管理，只包含商城的基本功能，结构简单，便于修改。

· 按分类浏览商品列表和商品详情（图片、价格、库存、售罄标识）
· 购物车以及填写收货地址下单
· 查看订单记录，付款前可取消订单
· 下单后自动扣减库存，取消后自动恢复
· 会员注册、信息修改、密码重置
· 支持深色/浅色主题和9种语言界面
· 在管理页面管理商品、分类和订单状态（付款、发货、完成、取消）

程序不包含在线支付接口，由管理员确认到账后更改订单状态，您可以自行接入所需的支付方式。适合作为开设小型商城或开发自有商城的基础。
'],
    8 => ['问卷调查', '登记题目并在线开展问卷调查的程序。支持单选、多选、自由填写以及根据答案延伸的子问题，可在管理页面查看答卷。', '
登记题目并在线收集答卷的问卷调查程序。

· 按分类组织题目，并可为每道题添加说明
· 单选、多选、自由填写
· 根据所选答案延伸的子问题
· 带图片的答案选项
· 按会员保存和修改答卷
· 在管理页面管理题目、答案、会员和答卷记录

适合作为面向会员开展系统性问卷的基础，例如客户满意度调查、生活习惯调查和研究问卷。
'],
    9 => ['广告管理与奖励广告', '登记广告并设定投放日程和目标人群，会员观看广告即可获得积分的奖励广告程序。积分可用于转盘抽奖、积分商店和提现，所有内容都在管理页面管理。', '
登记并管理广告主的广告，同时按观看情况向会员返还积分的广告管理兼奖励广告程序。

会员观看广告积累积分，可以玩转盘抽奖、在积分商店兑换商品，或申请提现。每个广告的奖励对每位会员只发放一次，转盘结果由服务器决定。

· 登记横幅、电话、全屏、应用安装广告并设置投放日程
· 设置兴趣、年龄段、性别、地区等定向信息，以及广告主、目标数量和奖励积分
· 积分获取与使用记录、提现申请
· 可设置概率和每日中奖次数的转盘，以及带连续签到礼物的签到
· 可管理库存和订单的积分商店
· 深色/浅色主题，会员页面支持4种语言（韩语、英语、日语、中文）
· 在管理页面（韩语）管理角色权限、搜索、CSV下载、统计以及登录和操作记录

适合作为开展奖励广告服务，或搭建同时运营自有广告和会员积分的网站的基础。
'],
    10 => ['健身房管理', '在健身房、健身中心一站式管理会员登记与咨询、会员卡、私教课程、签到、储物柜和运动服租借、商品销售与销售额的程序。', '
在健身房、健身中心一站式管理会员、课程、租借等的程序。

· 会员登记与咨询记录、来访渠道、体重记录
· 会员卡、私教(PT)等课程报名与教练分配
· 签到管理
· 储物柜、运动服租借管理
· 商品销售与订单、支付、销售额分析
· 向会员发送消息与保存常用语
· 员工、教练、多家门店管理
· 运动信息介绍与公告

在会员页面，会员可以自己购买会员卡并查看自己的使用记录。
'],
    11 => ['数值分析计算器', '求出四次及以下方程的全部实数解并绘制图像，逐步比较牛顿-拉弗森法、割线法、二分法和试位法逼近解的过程的免费计算器。', '
输入四次及以下的方程，即可求出全部实数解并在图像上标出，同时逐步展示几种代表性的数值分析方法逼近解的过程。目前在 na.jedaeroweb.co.kr 免费提供。

· 可直接书写 x^4、小数、分数等的方程输入，以及按系数输入
· 实数解与函数图像(拖动移动、放大、缩小)
· 逐步查看牛顿-拉弗森法、割线法、二分法、试位法的计算过程
· 比较四种方法对同一个解的结果与步数
· 点击图像即可更改初始值和区间
· 输入记录、深色/浅色主题，支持9种语言
· 解法原理说明与常见问题(FAQ)

适合学习数值分析的学生直观地比较各方法的差异和收敛过程，也适合需要快速求方程解的场合。
'],
    12 => ['快递分拣拼图', '在限定时间内把传送带上涌来的快递分拣到正确RT的免费网页游戏。通关全部五条线，用昵称一争排名吧。', '
在限定时间内把传送带上源源不断涌来的快递分拣到正确RT(笼车)的免费网页游戏。可以原汁原味地体验物流中心兼职和快递分拣工作的紧张感。目前在 sorter.jedaeroweb.co.kr 运营。

玩法
· 把传送带上的快递拖到编号相同的RT里。
· 看不到编号的快递(???)点一下即可确认编号。
· 破损的快递放进破损RT，送错的快递放进错分RT。
· 装满的RT送出去，换上新的RT。
· 不让快递掉到地上，坚持到下班时间就能进入下一条线。

从新人培训到正式员工，挑战通关全部五条线吧。分数可以用昵称登记，争夺今日和总排名，支持9种语言。
']
  },
  es: {
    1 => ['Página web de Jedaeroweb', 'La página web de Jedaeroweb que estás viendo ahora mismo. Un programa de web corporativa que presenta la empresa, sus programas y servicios y recibe pedidos online, con temas claro/oscuro y varios idiomas.', '
Este es el código fuente de la página web de Jedaeroweb que estás viendo ahora mismo. Es un programa de web corporativa que presenta la empresa junto con sus programas y servicios, y que incluso puede recibir pedidos online.

· Presentación de la empresa, avisos, preguntas frecuentes (FAQ) y consultas
· Lista de programas con presentación detallada (capturas, demos, enlaces a GitHub y descargas)
· Lista de servicios (productos), pedidos online y consulta del historial de pedidos
· Temas oscuro/claro y varios idiomas (coreano, inglés, japonés, chino y español)
· Panel de administración para gestionar todo: programas, productos, pedidos, consultas, avisos y más

Es una buena opción, tal cual o con tus propios cambios, cuando una pequeña empresa o un desarrollador independiente necesita un sitio para presentar su trabajo y sus servicios y recibir encargos.
'],
    2 => ['Comunidad Jedaeroweb', 'Un programa de comunidad de miembros con foros de charla, preguntas y respuestas, blog, galería, empleo y mercadillo. Admite inicio de sesión social y puntos, y funciona como servicio real.', '
Un programa de comunidad donde los miembros escriben publicaciones, dejan comentarios y conversan entre sí. Actualmente funciona como servicio real en community.jedaeroweb.co.kr.

· Foros de charla libre, preguntas y respuestas, blog y galería
· Foros de empleo y de mercadillo
· Comentarios, etiquetas y avisos
· Registro, inicio de sesión social e historial de puntos obtenidos por actividad
· Panel de administración para gestionar miembros, publicaciones y categorías

Es una buena base para sitios donde los miembros comparten información, como clubes, grupos de desarrolladores y comunidades locales.
'],
    3 => ['Mercado de subasta inversa', 'El cliente publica el trabajo que necesita, varias empresas pujan y el cliente compara presupuestos, portafolios y reseñas para elegir la que más le guste. Un programa de tienda de subasta inversa.', '
Un programa de tienda de subasta inversa que conecta a clientes que necesitan reformas u otras obras con empresas que las realizan.

Cuando el cliente publica el trabajo que quiere (espacio, superficie, planta, materiales, fechas deseadas, etc.), varias empresas pujan con sus precios y condiciones. El cliente compara los presupuestos, la información de cada empresa, sus portafolios y reseñas, y elige la puja que más le guste. Como las empresas compiten entre sí, el cliente encuentra fácilmente una con buenas condiciones.

· Publicación de trabajos, pujas de empresas y adjudicación (elección de puja)
· Perfiles de empresas, especialidades, portafolios y reseñas de trabajos
· Simulación de materiales, reservas, mensajes y notificaciones
· Recarga de puntos y pagos para empresas, venta de productos y carrito
· Blog, avisos, preguntas frecuentes (FAQ) y consultas
· Panel de administración para gestionar miembros, empresas, trabajos, pujas, pagos y ajustes del sitio

Además de reformas, se puede aplicar a cualquier servicio que funcione con presupuestos, como mudanzas, limpieza o reparaciones.
'],
    4 => ['Folleto sencillo', 'Una web sencilla tipo folleto para presentar una empresa, tienda u organización. Solo tiene lo esencial (presentación, historia, avisos, galería y consultas) para crear un sitio de forma rápida y ligera.', '
Un programa de web sencilla tipo folleto para presentar una empresa, tienda, organización o persona. Deja fuera las funciones complejas e incluye solo lo que de verdad hace falta para presentarse, promocionarse y recibir consultas.

· Página de presentación e historia
· Avisos, blog y galería
· Consultas (recibidas por tipo de consulta)
· Panel de administración donde editas tú mismo los textos y las fotos

Puedes usarlo enseguida cuando necesites un sitio ligero y rápido de montar, como la web de una pequeña tienda u organización o la página de presentación de un proyecto.
'],
    5 => ['Recogida de firmas', 'Un programa de campaña que recoge firmas online sobre un tema y muestra al momento cuántas personas han firmado. Los participantes pueden opinar en los foros de noticias, avisos y propuestas.', '
Un programa de campañas de firmas que recoge firmas online sobre un tema concreto y permite que los participantes compartan sus opiniones.

Los visitantes se registran como miembros para firmar y pueden ver al momento cuántas personas han firmado hasta ahora. No se queda en las firmas: en los foros de noticias relacionadas, avisos, propuestas y elogios, los participantes intercambian opiniones y se muestran su apoyo (recomendaciones).

· Firma, número de firmantes y lista pública de firmantes
· Foros de noticias relacionadas, avisos, propuestas y elogios con comentarios
· Avisos, preguntas frecuentes (FAQ) y galería
· Inicio de sesión social
· Panel de administración para gestionar miembros y publicaciones

Es una buena base para campañas ciudadanas de firmas, peticiones y sitios de campañas.
'],
    6 => ['Pedidos y gestión de cafetería (tienda)', 'Un programa de pedidos y gestión para pequeños negocios como cafeterías y tiendas. Gestiona productos, pedidos, puntos de miembros, varias sucursales y ventas solo con lo esencial, sin un TPV complejo.', '
Un programa de pedidos y gestión ligero y sencillo para pequeños negocios como cafeterías, tiendas y restaurantes pequeños. En lugar de un TPV caro y complicado, incluye solo las funciones que de verdad hacen falta, para que sea fácil de usar en el local desde el primer día.

· Categorías de productos y productos (fotos, precios)
· Recepción de pedidos, historial de pedidos y métodos de pago
· Miembros, grupos de miembros y tipos de miembro
· Acumulación y uso de puntos de miembros
· Varias sucursales (tiendas) y ajustes por sucursal
· Registro de ventas, ingresos y retiradas, y permisos de administrador

Encaja especialmente bien donde se gestionan pedidos y puntos para un grupo fijo de miembros, como la tienda de un colegio o de una empresa, o una cafetería de barrio.
'],
    7 => ['Tienda online', 'Un programa de tienda online para publicar productos y venderlos por internet.', '
Un programa de tienda online para publicar productos y recibir pedidos por internet. Incluye solo lo básico de una tienda, desde el catálogo hasta el carrito, los pedidos y el estado del envío, por lo que su estructura es sencilla y fácil de modificar.

· Listado de productos por categoría y ficha de producto (foto, precio, existencias, aviso de agotado)
· Carrito y pedido con dirección de entrega
· Historial de pedidos y cancelación antes del pago
· Las existencias se descuentan con cada pedido y se restauran al cancelarlo
· Registro de miembros, edición de datos y restablecimiento de contraseña
· Temas oscuro y claro, y pantallas en 9 idiomas
· Panel de administración para gestionar productos, categorías y estado de los pedidos (pagado, enviado, entregado, cancelado)

No incluye integración con pasarelas de pago: el administrador confirma el pago y después cambia el estado del pedido, y puedes añadir los métodos de pago que necesites. Es una buena base para abrir una tienda pequeña o desarrollar la tuya propia.
'],
    8 => ['Encuestas online', 'Un programa para realizar encuestas online. Admite selección única y múltiple, respuestas de texto libre y preguntas adicionales según la respuesta; las respuestas se consultan en el panel de administración.', '
Un programa de encuestas para registrar preguntas y recoger respuestas online.

· Preguntas agrupadas por categoría, con indicaciones para cada una
· Selección única, selección múltiple y texto libre
· Preguntas adicionales según la respuesta elegida
· Opciones de respuesta con fotos
· Respuestas guardadas por miembro, que cada uno puede modificar
· Panel de administración para gestionar preguntas, opciones, miembros y respuestas

Es una buena base para realizar encuestas estructuradas entre miembros, como encuestas de satisfacción, de hábitos de vida o de investigación.
'],
    9 => ['Gestión de anuncios y recompensas', 'Un programa de publicidad con recompensas: registra anuncios con calendario y público objetivo, y los miembros ganan puntos por verlos. Los puntos se usan en la ruleta, en la tienda de puntos o se canjean por dinero, y todo se gestiona en el panel de administración.', '
Un programa de gestión de anuncios y publicidad con recompensas para registrar y gestionar los anuncios de los anunciantes y devolver puntos a los miembros por verlos.

Los miembros acumulan puntos viendo anuncios y pueden girar la ruleta, canjearlos por productos en la tienda de puntos o solicitar su cambio por dinero. Cada anuncio paga su recompensa una sola vez por miembro y el resultado de la ruleta se decide en el servidor.

· Anuncios de banner, de llamada, a pantalla completa y de instalación de apps, con calendario de publicación
· Datos de segmentación como intereses, edad, sexo y región, además de anunciantes, cantidades objetivo y puntos de recompensa
· Historial de puntos ganados y gastados, y solicitudes de cambio por dinero
· Ruleta con probabilidades y límite diario de premios configurables, y control de asistencia con regalos por días consecutivos
· Tienda de puntos con gestión de existencias y pedidos
· Temas oscuro y claro, y páginas para miembros en 4 idiomas (coreano, inglés, japonés y chino)
· Panel de administración (en coreano) con permisos por rol, búsqueda, descarga en CSV, estadísticas y registros de acceso y de acciones

Es una buena base para poner en marcha un servicio de anuncios con recompensas o para crear un sitio que combine sus propios anuncios con puntos para miembros.
'],
    10 => ['Gestión de gimnasios', 'Un programa que gestiona todo en un gimnasio o centro de fitness: altas y consultas de socios, bonos, clases de PT, asistencia, alquiler de taquillas y ropa, venta de productos e ingresos.', '
Un programa que gestiona en un solo lugar los socios, las clases, los alquileres y más de un gimnasio o centro de fitness.

· Alta de socios, notas de consultas, cómo nos conocieron y registro de peso
· Inscripción en bonos, PT y otras clases, y asignación de entrenadores
· Control de asistencia (check-in)
· Alquiler de taquillas y de ropa deportiva
· Venta de productos, pedidos, pagos y análisis de ingresos
· Envío de mensajes a socios y guardado de frases habituales
· Gestión de personal, entrenadores y varias sucursales
· Información sobre ejercicios y avisos

En las páginas para socios, cada socio puede comprar sus bonos y consultar su propio historial de uso.
'],
    11 => ['Calculadora de análisis numérico', 'Una calculadora gratuita que encuentra todas las raíces reales de ecuaciones de hasta grado 4, dibuja la gráfica y compara paso a paso cómo los métodos de Newton-Raphson, secante, bisección y regula falsi llegan a la raíz.', '
Introduce una ecuación de grado 4 o menor y esta calculadora encuentra todas sus raíces reales, las marca en la gráfica y muestra paso a paso cómo los principales métodos de análisis numérico se acercan a cada raíz. Actualmente está disponible gratis en na.jedaeroweb.co.kr.

· Introduce la ecuación tal como la escribirías (x^4, decimales, fracciones) o por coeficientes
· Raíces reales y gráfica de la función (arrastra para moverla, acerca y aleja)
· Cálculo paso a paso con los métodos de Newton-Raphson, de la secante, de bisección y de regula falsi
· Compara los resultados y el número de pasos de los cuatro métodos para una misma raíz
· Haz clic en la gráfica para cambiar al momento el valor inicial o el intervalo
· Historial de entradas, temas oscuro/claro y 9 idiomas
· Explicación de cómo funcionan los métodos y preguntas frecuentes (FAQ)

Es útil para estudiantes de análisis numérico que quieren ver las diferencias entre métodos y cómo convergen, o para cualquiera que necesite las raíces de una ecuación rápidamente.
'],
    12 => ['Puzle de clasificación de paquetes', 'Un juego web gratuito en el que clasificas en el RT correcto los paquetes que llegan sin parar por una cinta transportadora antes de que se acabe el tiempo. Supera las cinco líneas y compite en el ranking con tu apodo.', '
Un juego web gratuito en el que clasificas en el RT (contenedor con ruedas) correcto los paquetes que llegan sin parar por una cinta transportadora antes de que se acabe el tiempo. Vive tal cual la tensión de un trabajo temporal en un centro logístico clasificando paquetes. Actualmente funciona en sorter.jedaeroweb.co.kr.

Cómo jugar
· Arrastra cada paquete de la cinta al RT con el mismo número.
· Toca los paquetes cuyo número no se ve (???) para descubrirlo.
· Mete los paquetes dañados en el RT de dañados y los que llegaron por error en el RT de mal clasificados.
· Envía los RT llenos y cámbialos por otros nuevos.
· Aguanta hasta el final del turno sin dejar caer ningún paquete al suelo para pasar a la siguiente línea.

Intenta superar las cinco líneas, desde la formación de nuevos empleados hasta la plantilla fija. Registra tu puntuación con un apodo para competir en el ranking del día y en el general. El juego está disponible en 9 idiomas.
']
  }
}

program_translations.each do |locale, programs|
  I18n.locale = locale

  programs.each do |id, (title, description, content)|
    program = Program.find(id)
    program.title = title
    program.description = description
    program.save!

    next unless content

    program_content = ProgramContent.find(id)
    program_content.content = content
    program_content.save!
  end
end

# 링크 이름: 한국어 이름 기준으로 번역 (github 은 번역 없이 한국어 값 그대로 사용)
program_link_titles = {
  '체험(현재 서비스 중)' => { en: 'Live (in service)', ja: '体験(運営中)', 'zh-CN': '体验（正在运营）', es: 'En vivo (en servicio)' },
  '체험(데모)' => { en: 'Demo', ja: '体験(デモ)', 'zh-CN': '体验（演示）', es: 'Demo' },
  '다운로드' => { en: 'Download', ja: 'ダウンロード', 'zh-CN': '下载', es: 'Descargar' }
}

ProgramLink.find_each do |program_link|
  titles = program_link_titles[program_link.translation_for(:ko).title.to_s.strip]
  next unless titles

  titles.each do |locale, title|
    I18n.locale = locale
    program_link.title = title
    program_link.save!
  end
end


# ------------------------------------------------------------
# 서비스(상품분류/상품) 다국어 (globalize)
# ------------------------------------------------------------
# 상품 설명은 db/seeds/product_descriptions.rb 에서 넣는다
product_translations = {
  en: {
    categories: {
      1 => ['Jedaeroweb program installation & setup', 'Get your website running on your own domain with a Jedaeroweb program.'],
      2 => ['Jedaeroweb program customization', 'We modify Jedaeroweb programs to work exactly the way you want.'],
      3 => ['Web & app development, maintenance', 'Building new web or app programs, and maintaining the programs you already have.'],
      4 => ['Server services', 'Server installation, configuration, migration and more.']
    },
    products: {
      1 => 'Basic Jedaeroweb program installation & setup',
      2 => 'Jedaeroweb program customization',
      3 => 'Problem fixing',
      4 => 'Speed improvement',
      5 => 'Server installation & setup',
      6 => 'Server migration',
      7 => 'Server technical support'
    }
  },
  ja: {
    categories: {
      1 => ['Jedaeroweb プログラムのインストール・設定', 'Jedaeroweb のプログラムで、ウェブサイトをご自身のドメインで動かせるようにします。'],
      2 => ['Jedaeroweb プログラムの修正・カスタマイズ', 'Jedaeroweb のプログラムをご希望どおりに修正し、オーダーメイドで制作します。'],
      3 => ['Web・アプリ制作、保守', '新しい Web やアプリの制作、既存プログラムの保守'],
      4 => ['サーバー関連', 'サーバーのインストール・設定・移転などの作業']
    },
    products: {
      1 => '基本 Jedaeroweb プログラムのインストール・設定',
      2 => 'Jedaeroweb プログラムのカスタマイズ',
      3 => '不具合の改善',
      4 => '速度改善',
      5 => 'サーバーのインストール・設定',
      6 => 'サーバー移転',
      7 => 'サーバー技術サポート'
    }
  },
  'zh-CN': {
    categories: {
      1 => ['正确网程序安装与设置', '使用正确网的程序，让网站在您自己的域名下运行。'],
      2 => ['正确网程序修改与定制服务', '按照您想要的方式修改正确网程序，进行定制开发。'],
      3 => ['网站与应用开发、维护', '开发新的网站或应用程序，以及维护您现有的程序。'],
      4 => ['服务器相关', '服务器安装、设置、迁移等工作。']
    },
    products: {
      1 => '正确网程序基本安装与设置',
      2 => '正确网程序定制修改',
      3 => '问题改进',
      4 => '速度优化',
      5 => '服务器安装与设置',
      6 => '服务器迁移',
      7 => '服务器技术支持'
    }
  },
  es: {
    categories: {
      1 => ['Instalación y configuración de programas de Jedaeroweb', 'Pon tu sitio web en marcha en tu propio dominio con un programa de Jedaeroweb.'],
      2 => ['Personalización de programas de Jedaeroweb', 'Modificamos los programas de Jedaeroweb para que funcionen exactamente como quieres.'],
      3 => ['Desarrollo y mantenimiento web y de apps', 'Creación de nuevos programas web o apps y mantenimiento de los programas que ya tienes.'],
      4 => ['Servicios de servidor', 'Instalación, configuración, migración de servidores y más.']
    },
    products: {
      1 => 'Instalación y configuración básica de programas de Jedaeroweb',
      2 => 'Personalización de programas de Jedaeroweb',
      3 => 'Corrección de problemas',
      4 => 'Mejora de velocidad',
      5 => 'Instalación y configuración de servidores',
      6 => 'Migración de servidores',
      7 => 'Soporte técnico de servidores'
    }
  }
}

product_translations.each do |locale, data|
  I18n.locale = locale

  data[:categories].each do |id, (title, content)|
    product_category = ProductCategory.find(id)
    product_category.title = title
    product_category.product_category_content.content = content
    product_category.save!
    product_category.product_category_content.save!
  end

  data[:products].each do |id, title|
    product = Product.find(id)
    product.title = title
    product.save!
  end
end

I18n.locale = I18n.default_locale

end
