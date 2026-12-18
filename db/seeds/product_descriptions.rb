# 상품 한 줄 설명(목록 카드)과 상세 설명. 5개 언어를 여기 한곳에서 관리한다.
#
# - db:seed 마지막에 함께 실행된다.
# - 이미 데이터가 있는 운영 서버에서는 이 파일만 따로 실행한다:
#     bin/rails db:seed:products
#   비어 있거나 예전 기본 문구 그대로인 설명만 채운다. 관리자 화면에서 직접 고친 설명은 그대로 둔다.
#   고친 설명까지 이 파일 내용으로 되돌리려면 FORCE=1 을 붙인다.

# 상품 id => [한 줄 설명, 소개 문장, [작업 내용], 신청할 때 적을 것]
descriptions = {
  "ko" => {
    1 => ["제대로웹 프로그램을 서버에 설치하고 내 도메인으로 바로 열리게 해 드립니다.",
          "서버 준비가 처음이어도 괜찮습니다. 서버 설정부터 프로그램 설치까지 대신해 드립니다.",
          ["프로그램을 운영할 서버 설정", "프로그램 설치와 기본 설정", "내 도메인 연결"],
          "신청서에서 원하는 프로그램을 골라 주세요. 이미 쓰는 서버나 도메인이 있으면 함께 적어 주세요."],
    2 => ["제대로웹 프로그램을 원하는 기능과 디자인에 맞게 고쳐 드립니다.",
          "마음에 드는 프로그램을 바탕으로 필요한 부분만 바꿔 내 사이트로 만듭니다.",
          ["화면 디자인과 문구 변경", "필요한 기능 추가와 변경", "쓰지 않는 기능 정리"],
          "바꾸고 싶은 화면이나 기능, 참고할 사이트 주소를 적어 주시면 도움이 됩니다."],
    3 => ["오류가 나거나 제대로 동작하지 않는 사이트의 원인을 찾아 고쳐 드립니다.",
          "지금 쓰는 웹사이트의 문제를 확인하고 바르게 동작하도록 고칩니다.",
          ["오류가 나는 원인 확인", "잘못 동작하는 기능 수정", "수정한 뒤 동작 확인"],
          "사이트 주소와 문제가 생기는 화면, 어떤 상황에서 생기는지 적어 주세요."],
    4 => ["느린 사이트의 원인을 찾아 더 빨리 열리도록 개선합니다.",
          "어디에서 시간이 걸리는지 확인하고 효과가 큰 부분부터 개선합니다.",
          ["느린 화면과 원인 확인", "이미지와 화면 구성 개선", "데이터베이스와 서버 설정 점검"],
          "사이트 주소와 특히 느린 화면을 적어 주세요."],
    5 => ["웹사이트를 운영할 서버를 설치하고 설정해 드립니다.",
          "서버를 새로 마련했다면 웹사이트를 올릴 수 있는 상태로 준비해 드립니다.",
          ["웹 서버 설치와 설정", "데이터베이스 등 필요한 프로그램 설치", "도메인과 HTTPS 연결"],
          "쓰고 있거나 쓸 예정인 서버, 올리려는 사이트의 종류를 적어 주세요."],
    6 => ["운영 중인 웹사이트를 새 서버로 옮겨 드립니다.",
          "지금 서버의 사이트와 데이터를 새 서버로 옮기고 잘 열리는지 확인합니다.",
          ["새 서버 설정", "사이트 파일과 데이터베이스 이전", "도메인 연결 변경과 동작 확인"],
          "지금 쓰는 서버와 옮길 서버, 희망하는 일정을 적어 주세요."],
    7 => ["서버를 운영하다 생기는 문제를 확인하고 해결을 도와드립니다.",
          "혼자 해결하기 어려운 서버 문제를 함께 살펴봅니다.",
          ["접속이 안 되거나 오류가 나는 원인 확인", "서버 설정 점검과 변경", "HTTPS 인증서와 업데이트 관련 지원"],
          "서버 환경과 지금 겪는 문제를 적어 주세요. 오류 문구가 있으면 함께 넣어 주세요."]
  },
  "en" => {
    1 => ["We install a Jedaeroweb program on your server and get it running on your own domain.",
          "New to servers? No problem. We take care of everything from server setup to installation.",
          ["Setting up the server for the program", "Installing the program and basic settings", "Connecting your domain"],
          "Pick the program you want in the form. If you already have a server or a domain, please mention it."],
    2 => ["We adapt a Jedaeroweb program to the features and design you want.",
          "Start from a program you like and change only what you need to make it your own site.",
          ["Design and text changes", "Adding or changing features", "Removing features you do not use"],
          "It helps to list the pages or features to change and any sites you would like us to look at."],
    3 => ["We find out why your site shows errors or does not work properly, and fix it.",
          "We look into the problems on your current website and get it working correctly.",
          ["Finding the cause of errors", "Fixing features that do not work", "Checking that everything works afterwards"],
          "Please give us the site address, the page with the problem and when it happens."],
    4 => ["We find out what slows your site down and make it load faster.",
          "We check where the time goes and improve the parts that matter most first.",
          ["Finding slow pages and their causes", "Improving images and page structure", "Checking the database and server settings"],
          "Please give us the site address and the pages that feel slowest."],
    5 => ["We install and configure the server that will run your website.",
          "If you have a new server, we get it ready to host your website.",
          ["Installing and configuring the web server", "Installing the database and other required software", "Connecting your domain and HTTPS"],
          "Tell us which server you use or plan to use and what kind of site you want to run."],
    6 => ["We move your running website to a new server.",
          "We move the site and its data to the new server and check that it opens correctly.",
          ["Setting up the new server", "Moving site files and the database", "Switching the domain and checking the result"],
          "Tell us about your current server, the new one and your preferred schedule."],
    7 => ["We look into problems with your server and help you solve them.",
          "We work through server problems that are hard to solve alone.",
          ["Finding the cause of outages and errors", "Checking and changing server settings", "Help with HTTPS certificates and updates"],
          "Describe your server and the problem. Please include any error message you see."]
  },
  "ja" => {
    1 => ["Jedaeroweb のプログラムをサーバーに設置し、ご自身のドメインで開けるようにします。",
          "サーバーが初めてでも大丈夫です。サーバーの設定から設置まで代行します。",
          ["プログラムを動かすサーバーの設定", "プログラムの設置と基本設定", "ドメインの接続"],
          "申込書でご希望のプログラムを選んでください。お使いのサーバーやドメインがあればご記入ください。"],
    2 => ["Jedaeroweb のプログラムを、ご希望の機能とデザインに合わせて修正します。",
          "気に入ったプログラムをもとに、必要な部分だけを変えてご自身のサイトにします。",
          ["デザインと文章の変更", "必要な機能の追加と変更", "使わない機能の整理"],
          "変更したい画面や機能、参考サイトのアドレスをご記入いただくと助かります。"],
    3 => ["エラーが出る、正しく動かないサイトの原因を調べて修正します。",
          "現在のサイトの問題を確認し、正しく動くように直します。",
          ["エラーの原因の確認", "正しく動かない機能の修正", "修正後の動作確認"],
          "サイトのアドレス、問題が起きる画面、どのようなときに起きるかをご記入ください。"],
    4 => ["サイトが遅い原因を調べ、より速く開くように改善します。",
          "どこに時間がかかっているかを確認し、効果の大きい部分から改善します。",
          ["遅い画面と原因の確認", "画像と画面構成の改善", "データベースとサーバー設定の点検"],
          "サイトのアドレスと、特に遅い画面をご記入ください。"],
    5 => ["サイトを運営するサーバーを構築し、設定します。",
          "新しく用意したサーバーを、サイトを公開できる状態に整えます。",
          ["Web サーバーの構築と設定", "データベースなど必要なソフトの導入", "ドメインと HTTPS の接続"],
          "お使いの、または使う予定のサーバーと、公開したいサイトの種類をご記入ください。"],
    6 => ["運営中のサイトを新しいサーバーへ移します。",
          "現在のサイトとデータを新しいサーバーへ移し、正しく開くか確認します。",
          ["新しいサーバーの設定", "サイトのファイルとデータベースの移行", "ドメインの切り替えと動作確認"],
          "現在のサーバー、移転先のサーバー、ご希望の日程をご記入ください。"],
    7 => ["サーバー運営中に起きた問題を確認し、解決をお手伝いします。",
          "お一人では解決しにくいサーバーの問題を一緒に確認します。",
          ["接続障害やエラーの原因の確認", "サーバー設定の点検と変更", "HTTPS 証明書と更新のサポート"],
          "サーバーの環境とお困りの内容をご記入ください。エラー文があれば一緒にお書きください。"]
  },
  "zh-CN" => {
    1 => ["把正确网程序安装到服务器，并让它在您自己的域名下运行。",
          "第一次使用服务器也没关系，从服务器设置到程序安装都由我们代为完成。",
          ["设置运行程序的服务器", "安装程序并完成基本设置", "连接您的域名"],
          "请在申请表中选择需要的程序。如果已有服务器或域名，请一并写明。"],
    2 => ["按照您需要的功能和设计修改正确网程序。",
          "以您喜欢的程序为基础，只修改需要的部分，做成您自己的网站。",
          ["修改页面设计和文字", "添加或修改所需功能", "整理不需要的功能"],
          "请写下想修改的页面或功能，以及可供参考的网站地址。"],
    3 => ["找出网站报错或运行不正常的原因并修复。",
          "检查您现有网站的问题，让它恢复正常运行。",
          ["查找报错原因", "修复运行不正常的功能", "修复后确认运行情况"],
          "请写明网站地址、出现问题的页面，以及在什么情况下出现。"],
    4 => ["找出网站变慢的原因，让它打开得更快。",
          "先确认时间花在哪里，再从效果最明显的部分开始改善。",
          ["查找较慢的页面及原因", "优化图片和页面结构", "检查数据库和服务器设置"],
          "请写明网站地址和特别慢的页面。"],
    5 => ["为您安装并设置运行网站的服务器。",
          "如果您准备了新的服务器，我们会把它设置到可以运行网站的状态。",
          ["安装并设置网页服务器", "安装数据库等所需程序", "连接域名和 HTTPS"],
          "请写明正在使用或准备使用的服务器，以及要运行的网站类型。"],
    6 => ["把正在运行的网站迁移到新的服务器。",
          "把现有网站和数据迁移到新服务器，并确认能够正常打开。",
          ["设置新的服务器", "迁移网站文件和数据库", "切换域名并确认运行情况"],
          "请写明目前的服务器、要迁移到的服务器和希望的时间安排。"],
    7 => ["检查服务器运行中出现的问题，并协助您解决。",
          "与您一起处理难以独自解决的服务器问题。",
          ["查找无法访问或报错的原因", "检查并修改服务器设置", "协助处理 HTTPS 证书和更新"],
          "请写明服务器环境和遇到的问题。如有错误提示，请一并附上。"]
  },
  "es" => {
    1 => ["Instalamos un programa de Jedaeroweb en tu servidor y lo dejamos funcionando en tu propio dominio.",
          "No importa si es tu primer servidor. Nos encargamos de todo, desde la configuración hasta la instalación.",
          ["Configuración del servidor para el programa", "Instalación del programa y ajustes básicos", "Conexión de tu dominio"],
          "Elige el programa en el formulario. Si ya tienes servidor o dominio, indícalo."],
    2 => ["Adaptamos un programa de Jedaeroweb a las funciones y el diseño que quieres.",
          "Partimos de un programa que te guste y cambiamos solo lo necesario para que sea tu sitio.",
          ["Cambios de diseño y textos", "Añadir o cambiar funciones", "Quitar funciones que no usas"],
          "Ayuda mucho que indiques las páginas o funciones por cambiar y algún sitio de referencia."],
    3 => ["Buscamos por qué tu sitio da errores o no funciona bien y lo corregimos.",
          "Revisamos los problemas de tu sitio actual para que funcione correctamente.",
          ["Búsqueda de la causa de los errores", "Corrección de funciones que fallan", "Comprobación después de los cambios"],
          "Indica la dirección del sitio, la página con el problema y cuándo ocurre."],
    4 => ["Buscamos qué hace lento tu sitio y lo mejoramos para que cargue más rápido.",
          "Vemos dónde se pierde el tiempo y empezamos por las mejoras de mayor efecto.",
          ["Búsqueda de páginas lentas y sus causas", "Mejora de imágenes y estructura de las páginas", "Revisión de la base de datos y del servidor"],
          "Indica la dirección del sitio y las páginas más lentas."],
    5 => ["Instalamos y configuramos el servidor para tu sitio web.",
          "Si tienes un servidor nuevo, lo dejamos listo para alojar tu sitio.",
          ["Instalación y configuración del servidor web", "Instalación de la base de datos y otros programas necesarios", "Conexión del dominio y HTTPS"],
          "Indica qué servidor usas o piensas usar y qué tipo de sitio quieres publicar."],
    6 => ["Trasladamos tu sitio web en funcionamiento a un servidor nuevo.",
          "Movemos el sitio y sus datos al servidor nuevo y comprobamos que abra bien.",
          ["Configuración del servidor nuevo", "Traslado de archivos y base de datos", "Cambio del dominio y comprobación"],
          "Indica tu servidor actual, el nuevo y las fechas que prefieres."],
    7 => ["Revisamos los problemas de tu servidor y te ayudamos a resolverlos.",
          "Vemos contigo los problemas de servidor difíciles de resolver a solas.",
          ["Búsqueda de la causa de caídas y errores", "Revisión y cambio de la configuración", "Ayuda con certificados HTTPS y actualizaciones"],
          "Describe tu servidor y el problema. Incluye el mensaje de error si lo hay."]
  }
}

# 모든 상품에 똑같이 들어가 있던 예전 기본 문구의 시작 부분
old_defaults = [
  '제대로웹의 프로그램이 운영될 서버 설정,설치 부터', '제대로웹의 프로그램을',
  'Starting with setting up and installing the server your Jedaeroweb', 'Jedaeroweb programs',
  'Jedaeroweb のプログラムを動かすサーバーの設定', 'Jedaeroweb のプログラムを',
  '从运行正确网程序的服务器设置与安装开始', '正确网的程序',
  'Empezando por la configuración e instalación del servidor en el que', 'Programas de Jedaeroweb'
]
long_defaults, short_defaults = old_defaults.partition { |text| text.length > 18 }
replaceable = lambda do |text|
  text = text.to_s.squish
  ENV['FORCE'].present? || text.empty? || short_defaults.include?(text) || long_defaults.any? { |old| text.start_with?(old) }
end

updated = kept = 0
ActiveRecord::Base.transaction do
  descriptions.each do |locale, products|
    products.each do |id, (summary, intro, items, request)|
      product = Product.find_by(id: id) or next
      content = product.product_content || product.build_product_content
      body = [intro, items.map { |item| "· #{item}" }.join("\n"), request].join("\n\n")

      Globalize.with_locale(locale) do
        # 다른 언어로 대체된 값이 아니라 이 언어에 저장된 값만 본다
        [[product, :description, summary], [content, :content, body]].each do |record, field, text|
          current = record.translations.find { |translation| translation.locale.to_s == locale }&.public_send(field)
          if current == text
            next
          elsif replaceable.call(current)
            record.public_send("#{field}=", text)
            record.save!
            updated += 1
          else
            kept += 1
          end
        end
      end
    end
  end
end
puts "상품 설명: #{updated}개 반영, 직접 고친 설명 #{kept}개는 그대로 둠"
