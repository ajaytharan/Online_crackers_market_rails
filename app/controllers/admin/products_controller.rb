class Admin::ProductsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  before_action :set_category
  before_action :set_product, only: [:show, :edit, :update, :destroy]
  layout 'admin'

  def index
    @products = @category.products
    @product = Product.new
  end

  def new
    @product = @category.products.new
  end

  def create
    @product = @category.products.build(product_params)
    if @product.save
      redirect_to admin_category_products_path(@category, @product), notice: 'Product was successfully created.'
    else
      render :new
    end
  end

  def show
  end

  def edit
  end

  def update
    @product.update!(product_params)
    redirect_to admin_category_products_path, notice: 'product was successfully updated.'
  end

  def destroy
    @product.destroy!
    redirect_to admin_category_products_path, notice: 'product was successfully destroyed.'
  end

  private

  def set_category
    @category = Category.find(params[:category_id])
  end

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:name, :price, :stock, :image)
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
