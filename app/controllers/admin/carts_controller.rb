class Admin::CartsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  before_action :set_order, only: [:order_destroy, :delivered_order_button, :delivered_order_destroy]
  layout 'admin'

  def order_view
    @orders = Cart.where(status: :ordered)
    render 'admin/orders/index'
  end

  def order_destroy
    @order.destroy!
    redirect_to admin_orders_path, notice: 'Order deleted successfully'
  end

  def delivered_order_button
    @order.update!(status: :delivered)
    redirect_to admin_orders_path, notice: 'Order delivered'
  end

  def delivered_order_view
    @delivered_orders = Cart.where(status: :delivered)
    render 'admin/delivered_orders/index'
  end

  def delivered_order_destroy
    @order.destroy!
    redirect_to admin_delivered_orders_path, notice: 'Delivered Orders Deleted successfully'
  end

  private

  def set_order
    @order = Cart.find(params[:id])
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
