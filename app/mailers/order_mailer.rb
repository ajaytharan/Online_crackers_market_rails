class OrderMailer < ApplicationMailer
   default from: 'no-reply@gmail.com'

  def order_confirmation(order)
    @user = current_user

    mail(
      to: @user.email,
      subject: "Order Confirmed-Sony Crackers Market - #{@user.name}"
    )
  end
end
