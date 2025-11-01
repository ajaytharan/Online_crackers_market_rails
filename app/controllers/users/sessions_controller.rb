# frozen_string_literal: true
class Users::SessionsController < Devise::SessionsController
  before_action :check_admin_secret_code, only: [:create]
  SECRET_CODE = '52SONY24'.freeze

  def new_admin
    self.resource = User.new
    resource.role = :admin
    render :new
  end

  def new_user
    self.resource = User.new
    resource.role = :user
    render :new
  end

  private
  
  def check_admin_secret_code
    if params[:user][:role] == 'admin' && params[:user][:secret_code] != SECRET_CODE
      redirect_to new_admin_login_path, alert: 'Invalid secret code'
    end
  end

  # GET /resource/sign_in
  # def new
  #   super
  # end

  # POST /resource/sign_in
  # def create
  #   super
  # end

  # DELETE /resource/sign_out
  # def destroy
  #   super
  # end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end
end
