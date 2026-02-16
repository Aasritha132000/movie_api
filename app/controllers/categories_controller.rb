class CategoriesController < ApplicationController
  before_action :authenticate_user

  def index
    render json: Category.all
  end

  def create
    category = Category.create(name: params[:name])
    render json: category
  end
end
