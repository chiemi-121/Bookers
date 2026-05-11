class BooksController < ApplicationController

  def index
    # IDの若い順に並べる要件に対応
    @books = Book.all.order(id: :asc)
    # 新規投稿用の空のインスタンス
    @book = Book.new
  end

  def create
    @book = Book.new(book_params)
    if @book.save
    # 成功した時：詳細画面へ飛ばす
    flash[:notice] = "Book was successfully created."
    redirect_to book_path(@book.id)
    else
    # 失敗した時：エラーメッセージを保持したまま「一覧画面」の見た目を出す
    @books = Book.all.order(id: :asc) # これがないと一覧部分が空になる
    render :index, status: :unprocessable_entity
    end
  end

  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

end 