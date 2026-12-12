class Product < ApplicationRecord
  translates :title, :description
  validates_presence_of :title
  belongs_to :product_category, counter_cache: true
  # 사이트에 보이는 상품: 상품과 분류가 모두 "보임"
  scope :visible, -> { where(enable: true).joins(:product_category).where(product_categories: { enable: true }) }
  has_many :orders, :through => :orders_products
  has_one :product_picture, dependent: :destroy
  has_one :product_content, dependent: :destroy
  accepts_nested_attributes_for :product_picture, :allow_destroy => true
  accepts_nested_attributes_for :product_content, :update_only => true
end
