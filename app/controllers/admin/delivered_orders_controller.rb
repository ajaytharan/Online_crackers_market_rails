class Admin::DeliveredOrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  before_action :set_delivered_order, only: [:destroy]
  layout 'admin'

  def index
    @delivered_orders = Cart.where(status: :delivered)
  end

  def destroy
    @delivered_order.destroy!
    redirect_to admin_delivered_orders_path, notice: 'Delivered Orders Deleted successfully'
  end

  private

  def set_delivered_order
    @delivered_order = Cart.find_by(id: params[:id])
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
