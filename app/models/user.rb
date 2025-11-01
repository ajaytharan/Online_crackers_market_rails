class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_one :cart, dependent: :destroy

  enum role: {user: 0, admin: 1}
  validates :secret_code, presence: true, if: -> { admin? }

  def create_cart
    Cart.create(user: self)
  end
end
