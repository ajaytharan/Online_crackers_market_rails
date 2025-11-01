class Product < ApplicationRecord
  belongs_to :category
  has_one_attached :image
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy

  scope :low_to_high, -> {order(price: :asc)}
  scope :high_to_low, -> {order(price: :desc)}

  scope :available, -> {where('stock > 0')}


  has_many :carts
end
