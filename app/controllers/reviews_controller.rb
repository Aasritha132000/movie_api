class ReviewsController < ApplicationController
  before_action :authenticate_user

  def create
    review = current_user.reviews.create(review_params)
    render json: review
  end

  private

  def review_params
    params.permit(:rating, :comment, :movie_id)
  end
end
