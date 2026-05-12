class BooksController < ApplicationController

  def index
    @books = Book.all.order(id: :asc)
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      flash[:notice] = "Book was successfully created."
      redirect_to book_path(@book.id)
    else
      @books = Book.all.order(id: :asc)
      render :index, status: :unprocessable_entity
    end
  end

  def show
    @book = Book.find(params[:id])
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params) # save ではなく update(book_params) を使います
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book.id)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find(params[:id]) # 削除したい本を見つける
    book.destroy                   # 削除する
    redirect_to books_path, status: :see_other         # 一覧画面へ戻る
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

end