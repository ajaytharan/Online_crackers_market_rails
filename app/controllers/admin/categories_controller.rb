class Admin::CategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_admin
  before_action :set_category, only: [:update, :destroy]
  layout 'admin'

  def index
    @categories = Category.all
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.create!(category_params)
    redirect_to admin_categories_path, notice: 'Category was successfully created.'
  end

  def update
    @category = Category.find(params[:id])
    @category.update!(category_params)
    redirect_to admin_categories_path, notice: 'Category successfully updated.'
  end

  def destroy
    @category.destroy!
    redirect_to admin_categories_path, notice: 'category was successfully destroyed.'
  end

  private

  def set_category
    @category = Category.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name, :image)
  end

  def authorize_admin
    redirect_to root_path, alert: 'Access Denied' unless current_user&.admin?
  end
end
