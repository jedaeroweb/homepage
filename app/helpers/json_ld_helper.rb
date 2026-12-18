module JsonLdHelper
  def json_ld_tag(type='website', options: {})
    data = case type.to_s
           when "organization"
             {
               "@context": "https://schema.org",
               "@type": "Organization",
               "url": root_url,
               "name": options[:name] || Rails.application.class.module_parent_name,
               "contactPoint": {
                 "@type": "ContactPoint",
                 "telephone": options[:phone] || "+82-2-0000-0000",
                 "contactType": "customer service",
                 "areaServed": "KR",
                 "availableLanguage": ["Korean", "English"]
               },
               "sameAs": options[:same_as] || []
             }

           when "local_business"
             {
               "@context": "https://schema.org",
               "@type": options[:business_type] || "LocalBusiness",
               "name": options[:name] || "My Business",
               "image": options[:image] || image_url("store.jpg"),
               "address": {
                 "@type": "PostalAddress",
                 "streetAddress": options[:street] || "서울시 종로구 123",
                 "addressLocality": options[:city] || "서울",
                 "postalCode": options[:zip] || "03000",
                 "addressCountry": "KR"
               },
               "telephone": options[:phone] || "+82-2-0000-0000",
               "url": root_url
             }

           else
             {
               "@context": "https://schema.org",
               "@type": "WebSite",
               "url": root_url,
               "name": options[:name] || I18n.t(:application_name),
               "alternateName": ["제대로웹", "Jedaeroweb"],
               "description": I18n.t(:meta_description),
               "inLanguage": I18n.locale.to_s,
               "publisher": json_ld_publisher
             }
           end

    return data
  end
  def json_ld_publisher
    {
      "@type": "Organization",
      "name": "Jedaeroweb",
      "url": root_url,
      "logo": {
        "@type": "ImageObject",
        "url": "#{request.base_url}/android-chrome-512x512.png"
      },
      "sameAs": ["https://github.com/jedaeroweb", "https://community.jedaeroweb.co.kr"]
    }
  end

  # 프로그램 스크린샷의 절대 주소 (밝은 화면 우선). 공유 이미지와 구조화 데이터에 쓴다
  def program_image_urls(program)
    program.program_pictures.filter_map do |picture|
      url = picture.light_picture.url.presence || picture.picture.url.presence
      URI.join(request.base_url, url).to_s if url
    end
  end

  # gretel 브레드크럼 -> BreadcrumbList
  def json_ld_for_breadcrumbs
    links = breadcrumbs.to_a
    return nil if links.size < 2

    {
      "@context": "https://schema.org",
      "@type": "BreadcrumbList",
      "itemListElement": links.each_with_index.map do |link, index|
        {
          "@type": "ListItem",
          "position": index + 1,
          "name": link.text,
          "item": URI.join(request.base_url, link.url).to_s
        }
      end
    }
  end

  def json_ld_script(data)
    return "" if data.blank?
    tag.script(json_escape(data.to_json).html_safe, type: "application/ld+json")
  end

  def json_ld_for_blog(post)
    {
      "@context": "https://schema.org",
      "@type": "BlogPosting",
      "mainEntityOfPage": {
        "@type": "WebPage",
        "@id": blog_url(post)
      },
      "headline": post.title,
      "description": post.description || truncate(strip_tags(post.content), length: 160),
      "image": post.blog_picture ? sl_get_thumb(post.blog_picture.picture.to_s,'medium') : '-',
      "author": {
        "@type": "Person",
        "name": post.user&.name || "익명"
      },
      "publisher": {
        "@type": "Organization",
        "name": "My Blog",
        "logo": {
          "@type": "ImageObject",
          "url": asset_url("favicon.ico")
        }
      },
      "genre": post.blog_category.title || "블로그",
      "datePublished": post.created_at.iso8601,
      "dateModified": post.updated_at.iso8601
    }
  end

  def json_ld_for_gallery(gallery)
    {
      "@context": "https://schema.org",
      "@type": "ImageGallery",
      "name": gallery.title,
      "url": gallery_url(gallery),
      "image": {
          "@type": "ImageObject",
          "url": gallery.photo.url,
          "caption": gallery.title,
          "thumbnail": sl_get_thumb(gallery.photo.to_s,'medium')
        },
      "datePublished": gallery.created_at.iso8601,
      "dateModified": gallery.updated_at.iso8601
    }
  end

  def json_ld_for_faq_page(faqs)
    {
      "@context": "https://schema.org",
      "@type": "FAQPage",
      "mainEntity": faqs.map do |faq|
        {
          "@type": "Question",
          "name": faq.title,
          "acceptedAnswer": {
            "@type": "Answer",
            "text": faq.localized_content.to_plain_text.squish
          }
        }
      end
    }
  end

  def json_ld_for_profile()
    {
      "@context": "https://schema.org",
      "@type": "ProfilePage",
      "mainEntity": {
        "@type": "Person",
        "name": "정진규",
        "url": 'https://www.jingyu.pe.kr',
        "image": asset_url('intro.jpg'),
        "jobTitle": "은퇴자",
        "birthDate": "1953-11-02"
      }
    }
  end

  def json_ld_for_about()
    {
      "@context": "https://schema.org",
      "@type": "AboutPage",
      "name": "Jedaeroweb",
      "url": intro_url,
      "mainEntity": {
        "@type": "Organization",
        "name": "Jedaeroweb",
        "url": root_url,
        "logo": "#{request.base_url}/android-chrome-512x512.png"
      }
    }

  end

  def json_ld_for_programs(programs)
    {
      "@context": "https://schema.org",
      "@type": "ItemList",
      "itemListElement": programs.each_with_index.map do |program, index|
        {
          "@type": "ListItem",
          "position": index + 1,
          "item": {
            "@type": "SoftwareApplication",
            "name": program.title,
            "description": program.description,
            "url": program_url(program)
          }
        }
      end
    }
  end

  def json_ld_for_program(program)
    {
      "@context": "https://schema.org",
      "@type": "SoftwareApplication",
      "name": program.title,
      "description": program.description,
      "applicationCategory": "BusinessApplication",
      "operatingSystem": "Web",
      "url": program_url(program),
      "sameAs": program.service_link.presence,
      "image": program_image_urls(program).presence,
      "offers": { "@type": "Offer", "price": 0, "priceCurrency": "KRW" },
      "publisher": json_ld_publisher
    }.compact
  end

  def json_ld_for_product_categories(product_categories)
    {
      "@context": "https://schema.org",
      "@type": "ItemList",
      "itemListElement": product_categories.each_with_index.map do |category, index|
        {
          "@type": "ListItem",
          "position": index + 1,
          "item": {
            "@type": "Thing",
            "name": category.title,
            "url": orders_url(product_category: category.id)
          }
        }
      end
    }
  end

  def json_ld_for_products(products)
    {
      "@context": "https://schema.org",
      "@type": "ItemList",
      "itemListElement": products.each_with_index.map do |product, index|
        {
          "@type": "ListItem",
          "position": index + 1,
          "item": json_ld_for_product(product)
        }
      end
    }
  end


  def json_ld_for_product(product)
    json = {
      "@context": "https://schema.org",
      "@type": "Product",
      "name": product.title,
      "category": product.product_category.title,
      "offers": {
        "@type": "Offer",
        "price": product.price,
        "priceCurrency": "KRW",
        "availability": "https://schema.org/InStock",
        "url": orders_url(product: product.id)
      }
    }

    if product.product_content&.content.present?
      json["description"] = strip_tags(product.product_content.content).squish
    end

    json
  end
end