class ActorsController < ApplicationController
  before_action :authenticate_user

  def index
    render json: Actor.all
  end

  def show
    actor = Actor.find(params[:id])
    render json: actor, include: :movies
  end

  def create
    actor = Actor.create(actor_params)
    render json: actor
  end

  private

  def actor_params
    params.permit(:name)
  end
end
