class ProductsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_category

  def index
    @products = @category.products
    @cart = current_user.cart
    if params[:sort].present?
      case params[:sort].to_i
      when 0
        @products = @products.low_to_high
      when 1
        @products = @products.high_to_low
      when 2
        @products = @products.available
      end
    end
  end

  def show
  end

  private

  def set_category
    @category = Category.find_by(id: params[:category_id])
  end
end
