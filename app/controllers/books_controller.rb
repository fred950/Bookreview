class BooksController < ApplicationController
  def index
    @books = Book.all
  end

  def show
    @book = Book.find(params[:id])
    @reviews = @book.reviews
  end

  def new
    @book = Book.new
  end

  def create
    book_data = BookApiService.fetch_book_details(params[:isbn])

    if book_data
      @book = Book.new(book_data)
      if @book.save
        redirect_to @book, notice: "Book was successfully created."
      else
        render :new
      end
    else
      flash[:alert] = "Book not found."
      render :new
    end
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])

    if @book.update(book_params)
      redirect_to @book, notice: "Book details were successfully updated."
    else
      render :edit
    end
  end

  def destroy
    @book = Book.find(params[:id])
    @book.destroy
    redirect_to books_path, notice: "Book and its reviews were successfully deleted."
  end

  private

  def book_params
    params.require(:book).permit(:title, :author, :isbn, :cover_image)
  end
end
