class ReviewsController < ApplicationController
  def create
    @book = Book.find(params[:book_id])
    @review = @book.reviews.build(review_params)
    if @review.save
      redirect_to @book, notice: "Review was successfully created."
    else
      render "books/show"
    end
  end

  def destroy
    @review = Review.find(params[:id])
    @review.destroy
    redirect_to book_path(@review.book), notice: "Review was successfully deleted."
  end

  private

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
