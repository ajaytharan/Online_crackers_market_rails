class OrdersController < ApplicationController
  before_action :authenticate_user!

  def new
    @order = Order.new
    @discount = Discount.current_discount.value
	  @cart = current_user.cart
	  @over_all_price = @cart.cart_items.sum { |item| item.product.price * item.quantity }
  	@final_price = @over_all_price - (@discount * @over_all_price / 100)
  end

  def create
	   @order = Order.create!(order_params.merge(
      discount: Discount.current_discount.value,
      over_all_price: current_user.cart.cart_items.sum { |item| item.product.price * item.quantity },
      final_price: calculate_final_price(current_user.cart)
    ))

    current_user.cart.cart_items.each do |cart_item|
      OrderItem.create!(
        order: @order,
        product: cart_item.product,
        quantity: cart_item.quantity
      )
      product = cart_item.product
      product.stock -= cart_item.quantity
      product.save!
    end

    current_user.cart.cart_items.destroy_all
    redirect_to bill_order_path(@order), notice: 'Order placed successfully!'
  end

  def bill
    @order = Order.find_by(id: params[:id])
    @order_items = @order.order_items
  end

  def bill_pdf
    @order = Order.find_by(id: params[:id])
    @order_items = @order.order_items
    respond_to do |format|
      format.pdf do
        render pdf: 'order_' + @order.id.to_i,
         template: 'orders/bill_pdf',
         layout: 'pdf',
         formats: [:html],
       	 handlers: [:erb],          
         disposition: 'attachment'
      end
  end
end

	private

  def order_params
    params.require(:order).permit(:customer_name, :address, :state, :pin_code, :phone)
  end
end
