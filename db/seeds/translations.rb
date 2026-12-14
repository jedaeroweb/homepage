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
I18n.locale = :en

program_en = {
  1 => ['Jedaeroweb Homepage', 'The Jedaeroweb homepage you are looking at right now. A company introduction site.'],
  2 => ['Jedaeroweb Community', 'A community program where members can talk with each other.'],
  3 => ['Reverse Auction Mall', 'A program where buyers pick the bid they like best from sellers and proceed with it.'],
  4 => ['Simple Pamphlet', 'A simple pamphlet program for introducing something.'],
  5 => ['Signature Campaign', 'A program for collecting signatures on an issue and exchanging opinions in a community.'],
  6 => ['Cafe (Shop) Orders & Management', 'A program for managing members, products and orders at cafes, shops and similar stores.'],
  7 => ['Online Shop', 'An online shopping mall program.'],
  8 => ['Gym Management', 'A program for managing members, classes, rentals and more at a gym.'],
  9 => ['Numerical Analysis Calculator', 'Finds the real roots of equations up to degree 4, draws the graph, and compares the steps of the Newton-Raphson, secant, bisection and false position methods.'],
  10 => ['Parcel Sorting Puzzle', 'A free web game where you sort the parcels pouring down a conveyor belt within a time limit.']
}

program_en.each do |id, (title, description)|
  program = Program.find(id)
  program.title = title
  program.description = description
  program.save!
end

program_content1 = ProgramContent.find(1)
program_content1.content = '
The Jedaeroweb homepage
It has basic features such as company introduction and inquiries, plus choosing a program and ordering it.
'
program_content1.save!

I18n.locale = :'zh-CN'

program_zh = {
  1 => ['正确网主页', '您正在浏览的正确网主页，用于公司介绍。'],
  2 => ['正确网社区', '会员之间交流沟通的社区程序。'],
  3 => ['反向拍卖商城', '买家从卖家的竞标中挑选满意的一方进行交易的程序。'],
  4 => ['简易宣传册', '用于介绍的简易宣传册程序。'],
  5 => ['签名征集', '针对特定事项征集签名并进行社区意见交流的程序。'],
  6 => ['咖啡厅（小卖部）点单与管理', '在咖啡厅、小卖部等场所管理会员、商品、订单等的程序。'],
  7 => ['购物商城', '购物商城程序。'],
  8 => ['健身房管理', '在健身房管理会员、课程、租借等的程序。'],
  9 => ['数值分析计算器', '求四次及以下方程的实数解并绘制图像，比较牛顿-拉弗森法、割线法、二分法和试位法的计算过程。'],
  10 => ['快递分拣拼图', '在限定时间内分拣传送带上涌来的快递的免费网页游戏。']
}

program_zh.each do |id, (title, description)|
  program = Program.find(id)
  program.title = title
  program.description = description
  program.save!
end

program_content1 = ProgramContent.find(1)
program_content1.content = '
正确网主页
具备公司介绍、咨询等基本功能，以及选择程序并下单的功能。
'
program_content1.save!

I18n.locale = :ja

program_ja = {
  1 => ['Jedaeroweb ホームページ', 'いまご覧いただいている Jedaeroweb のホームページです。会社紹介用のサイトです。'],
  2 => ['Jedaeroweb コミュニティ', '会員同士で交流できるコミュニティプログラムです。'],
  3 => ['逆オークションモール', '購入者が販売者の入札の中から気に入ったものを選んで取引を進めるプログラムです。'],
  4 => ['シンプル紹介パンフレット', '紹介を目的としたシンプルなパンフレットプログラムです。'],
  5 => ['署名集め', '特定のテーマについて署名を集め、コミュニティで意見を交換するプログラムです。'],
  6 => ['カフェ(売店)注文・管理', 'カフェや売店などで会員・商品・注文などを管理するプログラムです。'],
  7 => ['ショッピングモール', 'ショッピングモールのプログラムです。'],
  8 => ['ジム管理', 'ジムで会員・受講・レンタルなどを管理するプログラムです。'],
  9 => ['数値解析計算機', '4次以下の方程式の実数解を求めてグラフで表示し、ニュートン・ラフソン法、割線法、二分法、はさみうち法の計算過程を比較するプログラムです。'],
  10 => ['宅配仕分けパズル', 'ベルトコンベアから次々と流れてくる荷物を制限時間内に仕分ける無料のWebゲームです。']
}

program_ja.each do |id, (title, description)|
  program = Program.find(id)
  program.title = title
  program.description = description
  program.save!
end

program_content1 = ProgramContent.find(1)
program_content1.content = '
Jedaeroweb のホームページ
会社紹介やお問い合わせなどの基本機能に加え、プログラムを選んで注文する機能があります。
'
program_content1.save!

I18n.locale = :es

program_es = {
  1 => ['Página web de Jedaeroweb', 'La página web de Jedaeroweb que estás viendo ahora mismo. Un sitio de presentación de la empresa.'],
  2 => ['Comunidad Jedaeroweb', 'Un programa de comunidad donde los miembros pueden conversar entre sí.'],
  3 => ['Mercado de subasta inversa', 'Un programa en el que los compradores eligen la oferta que más les gusta entre las de los vendedores y continúan con ella.'],
  4 => ['Folleto sencillo', 'Un programa de folleto sencillo para presentar algo.'],
  5 => ['Recogida de firmas', 'Un programa para recoger firmas sobre un tema e intercambiar opiniones en una comunidad.'],
  6 => ['Pedidos y gestión de cafetería (tienda)', 'Un programa para gestionar miembros, productos y pedidos en cafeterías, tiendas y negocios similares.'],
  7 => ['Tienda online', 'Un programa de tienda online.'],
  8 => ['Gestión de gimnasios', 'Un programa para gestionar miembros, clases, alquileres y más en un gimnasio.'],
  9 => ['Calculadora de análisis numérico', 'Encuentra las raíces reales de ecuaciones de hasta grado 4, dibuja la gráfica y compara los pasos de los métodos de Newton-Raphson, de la secante, de bisección y de regula falsi.'],
  10 => ['Puzle de clasificación de paquetes', 'Un juego web gratuito en el que clasificas los paquetes que llegan sin parar por una cinta transportadora antes de que se acabe el tiempo.']
}

program_es.each do |id, (title, description)|
  program = Program.find(id)
  program.title = title
  program.description = description
  program.save!
end

program_content1 = ProgramContent.find(1)
program_content1.content = '
La página web de Jedaeroweb
Tiene funciones básicas como la presentación de la empresa y las consultas, además de la posibilidad de elegir un programa y pedirlo.
'
program_content1.save!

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
# 상품 1,3,4,5 의 상세 설명은 한국어 원문이 같아서 같은 번역을 쓴다
product_content_setup = {
  en: "\nStarting with setting up and installing the server your Jedaeroweb program will run on,\nwe configure and install the program so it runs on your own domain.\n",
  ja: "\nJedaeroweb のプログラムを動かすサーバーの設定・インストールから始めて、\nプログラムを設定・インストールし、ご自身のドメインで動くようにします。\n",
  'zh-CN': "\n从运行正确网程序的服务器设置与安装开始，\n到程序的设置与安装，让它在您自己的域名下运行。\n",
  es: "\nEmpezando por la configuración e instalación del servidor en el que funcionará tu programa de Jedaeroweb,\nconfiguramos e instalamos el programa para que funcione en tu propio dominio.\n"
}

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
    },
    contents: { 1 => product_content_setup[:en], 2 => "\nJedaeroweb programs\n", 3 => product_content_setup[:en], 4 => product_content_setup[:en], 5 => product_content_setup[:en] }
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
    },
    contents: { 1 => product_content_setup[:ja], 2 => "\nJedaeroweb のプログラムを\n", 3 => product_content_setup[:ja], 4 => product_content_setup[:ja], 5 => product_content_setup[:ja] }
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
    },
    contents: { 1 => product_content_setup[:'zh-CN'], 2 => "\n正确网的程序\n", 3 => product_content_setup[:'zh-CN'], 4 => product_content_setup[:'zh-CN'], 5 => product_content_setup[:'zh-CN'] }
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
    },
    contents: { 1 => product_content_setup[:es], 2 => "\nProgramas de Jedaeroweb\n", 3 => product_content_setup[:es], 4 => product_content_setup[:es], 5 => product_content_setup[:es] }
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

  data[:contents].each do |product_id, content|
    product_content = ProductContent.find_by!(product_id: product_id)
    product_content.content = content
    product_content.save!
  end
end

I18n.locale = I18n.default_locale

end
