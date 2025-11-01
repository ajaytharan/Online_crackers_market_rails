class CartsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_cart, only: [:show, :add_product, :clear_cart, :remove_product, :update_quantity, :place_order_view, :place_order]

 def show
    @cart = Cart.find_or_create_by(user: current_user, status: :active)
    @cart.product_details.reject! do |item|
      Product.find_by(id: item['product_id']).nil?
    end
    @cart.save if @cart.changed?
    @total_price = calculate_total_price
    @discount = Discount.current_discount.value
    @final_price = @total_price * ((100 - @discount) / 100.0)
  end

  def add_product
    product = Product.find(params[:product_id])
    quantity = params[:quantity].to_i

    if quantity > product.stock
      redirect_to category_products_path(product.category), alert: 'Only ' + product.stock.to_s + ' items in stock. Cannot update the cart to a higher quantity.'
      return
    end

    existing_product = @cart.product_details.find { |item| item['product_id'] == product.id }

    if existing_product
      new_quantity = existing_product['quantity'] + quantity
      if new_quantity <= product.stock
        existing_product['quantity'] = new_quantity
      else
        redirect_to category_products_path(product.category), alert: 'Only ' + product.stock.to_s + ' items in stock. Cannot update the cart to a higher quantity.'
        return
      end
    else
      @cart.product_details << { 'product_id' => product.id, 'quantity' => quantity }
    end

    @cart.save
    redirect_to category_products_path(product.category), notice: product.name.to_s + ' has been added to your cart with quantity ' + new_quantity.to_s
  end

  def clear_cart
    @cart.update(product_details: [])
    redirect_to cart_path, notice: 'Cart cleared successfully!'
  end

  def remove_product
    product_id = params[:product_id]
    product_details = @cart.product_details.reject { |item| item['product_id'] == product_id.to_i }
    @cart.update(product_details: product_details)
    redirect_to cart_path, notice: 'Product removed from cart successfully!'
  end

  def update_quantity
    product = Product.find(params[:product_id])
    quantity = params[:quantity].to_i

    if quantity <= 0
      redirect_to cart_path, alert: "Quantity must be at least 1."
      return
    elsif quantity > product.stock
      redirect_to cart_path, alert: 'Only ' + product.stock.to_s + ' items in stock. Cannot update the cart to a higher quantity.'
      return
    end
    existing_product = @cart.product_details.find { |item| item['product_id'] == product.id }
    existing_product['quantity'] = quantity
    @cart.save
    redirect_to cart_path, notice: 'Quantity updated successfully.'
  end

  def place_order_view
    @place_order = @cart
    @over_all_price = calculate_total_price
    @discount = Discount.current_discount.value
    @final_price = @over_all_price * ((100 - @discount) / 100.0)
  end

  def place_order
    @over_all_price = calculate_total_price
    @discount = Discount.current_discount.value
    @final_price = @over_all_price * ((100 - @discount) / 100.0)

    @cart.product_details.each do |item|
      product = Product.find_by(id: item['product_id'])
      ordered_quantity = item['quantity']
      product.update(stock: product.stock - ordered_quantity)
    end

    @cart.update(cart_params.merge(
      status: :ordered,
      over_all_price: @over_all_price,
      discount: @discount,
      final_price: @final_price
      )
    )

    @cart = Cart.create!(user: current_user, status: :active)
    redirect_to bill_path, notice: 'Order placed successfully!'
  end

  def bill
    @order = Cart.where(user: current_user, status: :ordered).order(created_at: :desc).first
    if @order
      @order.product_details.reject! { |item| Product.find_by(id: item['product_id']).nil? }
      @order.save if @order.changed?
      @total_price = @order.product_details.sum do |item|
        product = Product.find_by(id: item['product_id'])
        product ? product.price * item['quantity'] : 0
      end
    end
  end

  def bill_pdf
    @order = Cart.where(user: current_user, status: :ordered).order(created_at: :desc).first
    if @order
      @order.product_details.reject! { |item| Product.find_by(id: item['product_id']).nil? }
      @order.save if @order.changed?
      @total_price = @order.product_details.sum do |item|
        product = Product.find_by(id: item['product_id'])
        product ? product.price * item['quantity'] : 0
      end
    end
    respond_to do |format|
      format.pdf do
        render pdf: @order.customer_name.to_s + ' - sony crackers',
         template: 'carts/bill_pdf',
         layout: 'pdf',
         formats: [:html],
         handlers: [:erb],          
         disposition: 'attachment'
      end
      end
  end

  private

  def set_cart
    @cart = Cart.find_or_create_by(user: current_user, status: :active)
  end

  def cart_params
    params.require(:cart).permit(:customer_name, :customer_address, :customer_pin_code, :customer_phone)
  end

  def calculate_total_price
    @cart.product_details.sum do |item|
      product = Product.find_by(id: item['product_id'])
        if product.nil?
          @cart.product_details.delete(item)
          next 0 
        end
      product.price * item['quantity']
    end
  end
end
