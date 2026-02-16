def show
  movie = Movie.find(params[:id])
  render json: movie, include: [:reviews, :actors, :heroine]
end
