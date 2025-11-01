class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def create
    @cart = current_user.cart || current_user.create_cart!
    @product = Product.find(params[:product_id])
    @quantity = params[:quantity].to_i
    @cart_item = @cart.cart_items.find_or_initialize_by(product: @product)
    @cart_item.quantity = (@cart_item.quantity || 0) + @quantity

    if @cart_item.save
      redirect_to category_products_path(@product.category), notice: "#{@product.name} has been added to your cart with quantity #{@cart_item.quantity}."
    else
      redirect_to category_products_path(@product.category), alert: 'Could not add product to cart'
    end
  end

  def update
    @cart_item = CartItem.find(params[:id])
    @product = @cart_item.product

    if cart_item_params[:quantity].to_i <= @product.stock
      if @cart_item.update(cart_item_params)
        redirect_to cart_path, notice: 'Cart updated'
      else
        redirect_to cart_path, alert: 'Could not update cart'
      end
    else
      redirect_to cart_path, alert: 'Only #{@product.stock} items in stock. Cannot update the cart to a higher quantity.'
    end
  end

  def destroy
    @cart_item = CartItem.find(params[:id])
    @cart_item.destroy
    redirect_to cart_path
  end

  private

  def cart_item_params
    params.require(:cart_item).permit(:quantity)
  end
end
