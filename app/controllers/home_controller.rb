class HomeController < ApplicationController
  def index
    @discount = Discount.current_discount.value
  end

  def about
  end

  def contact
    @contact = Contact.new
  end

  def create_contact
    @contact = Contact.create!(contact_params)
    redirect_to contact_path, notice: 'contact sent, we will contact you soon.'
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :phone, :message)
  end
end
