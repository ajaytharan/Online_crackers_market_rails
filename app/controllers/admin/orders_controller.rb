class Admin::OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  before_action :set_order, only: [:show, :destroy]
  layout 'admin'

  def index
    @orders = Cart.where(status: :ordered)
  end

  def show
  end

  def destroy
    @order.destroy!
    redirect_to admin_orders_path, notice: 'Order deleted successfully'
  end

  def delivered_order
    @order = Order.find(params[:id])
    DeliveredOrder.create!(
      customer_name: @order.customer_name,
      address: @order.address,
      state: @order.state,
      pin_code: @order.pin_code,
      phone: @order.phone,
      over_all_price: @order.over_all_price,
      discount: @order.discount,
      final_price: @order.final_price
      )
    @order.destroy
    redirect_to admin_orders_path, notice: 'Order delivered'
  end

  private

  def set_order
    @order = Cart.find(params[:id])
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
