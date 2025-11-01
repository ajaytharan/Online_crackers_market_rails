class Order < ApplicationRecord
	has_many :order_items, dependent: :destroy
	has_many :products, through: :order_items
	validates :customer_name, :address, :state, :pin_code, :phone, :over_all_price, :discount, :final_price, presence: true
end
