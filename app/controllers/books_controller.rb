class BooksController < ApplicationController
  skip_before_action :verify_authenticity_token

  def index
    books = Book.all
    render json: books, status: :ok
  end

  def create
    book = Book.new(book_params)
    if book.save
      render json: book, status: :created
    else
      render json: { errors: book.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    book = Book.find_by(id: params[:id])
    if book
      render json: book, status: :ok
    else
      render json: { error: "Book not found" }, status: :not_found
    end
  end

  def update 
    book = Book.find_by(id: params[:id])
    if book
      if book.update(book_params)
        if book.available && book.copies_count <= 0
          book.available = false
          book.save
        end
        render json: book, status: :ok
      else
        render json: { errors: book.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Book not found" }, status: :not_found
    end
  end

  def destroy
    book = Book.find_by(id: params[:id])
    if book
      book.destroy
      head :no_content
    else
      render json: { error: "Book not found" }, status: :not_found
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :author, :published_date, :available, :copies_count, :isbn)
  end
end
