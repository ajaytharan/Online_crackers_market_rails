class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  layout 'admin'

  def index
    @total_recevied_orders = Cart.where(status: :ordered).count
    @total_Delivered_orders = Cart.where(status: :delivered).count
  end

  def discount
    @discount = Discount.current_discount.value
  end

  def update_discount
    @discount_record = Discount.current_discount
    @discount_record.update(value: params[:discount].to_i)
    redirect_to admin_discount_path, notice: 'Discount updated successfully'
  end

  def contact_index
    @contacts = Contact.all
  end

  def contact_destroy
    @contact = Contact.find_by(id: params[:id])
    @contact.destroy!
    redirect_to admin_contacts_path, notice: 'Contact deleted successfully'
  end

  def customers
    @customers = User.all
  end 

  private

  def set_contact
    @contact = Contact.find(params[:id])
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
