class HeroinesController < ApplicationController
  def index
    render json: Heroine.all
  end

  def show
    render json: Heroine.find(params[:id])
  end

  def create
    heroine = Heroine.create(heroine_params)
    render json: heroine
  end

  private

  def heroine_params
    params.permit(:name, :movie_id)
  end
end
