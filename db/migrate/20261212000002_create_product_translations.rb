class CreateProductTranslations < ActiveRecord::Migration[7.1]
  # 서비스(상품분류/상품) 이름과 설명을 다국어(globalize)로 바꾼다.
  # 기존 값은 기본 언어(ko) 번역으로 옮겨진다.
  def up
    ProductCategory.create_translation_table!({ title: :string }, { migrate_data: true })
    ProductCategoryContent.create_translation_table!({ content: :text }, { migrate_data: true })
    Product.create_translation_table!({ title: :string, description: :string }, { migrate_data: true })
    ProductContent.create_translation_table!({ content: :text }, { migrate_data: true })

    # 번역 값은 번역 테이블에만 저장되므로 원래 컬럼의 NOT NULL을 푼다
    change_column_null :product_categories, :title, true
    change_column_null :product_category_contents, :content, true
    change_column_null :products, :title, true
    change_column_null :product_contents, :content, true
  end

  def down
    ProductCategory.drop_translation_table!(migrate_data: true)
    ProductCategoryContent.drop_translation_table!(migrate_data: true)
    Product.drop_translation_table!(migrate_data: true)
    ProductContent.drop_translation_table!(migrate_data: true)
  end
end
