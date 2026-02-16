class MoviesController < ApplicationController
  before_action :authenticate_user

  def index
    render json: Movie.all
  end

  def show
    movie = Movie.find(params[:id])
    render json: movie, include: [:reviews, :actors, :heroine]
  end

  def create
    movie = Movie.create(movie_params)
    render json: movie
  end

  def add_actor
    movie = Movie.find(params[:id])
    actor = Actor.find(params[:actor_id])

    movie.actors << actor

    render json: { message: "Actor added to movie successfully" }
  end

  private

  def movie_params
    params.permit(:title, :description, :category_id)
  end
end
