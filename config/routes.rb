Rails.application.routes.draw do
  # トップページ
  get 'homes/top' => 'homes#top'

  # Booksコントローラの各ページ
  get 'books/new'    => 'books#new'
  get 'books'        => 'books#index'
  
  # 【修正】名前(as: 'book')を付けました
  get 'books/:id'    => 'books#show', as: 'book'
  
  # 【修正】URLに :id を追加しました
  get 'books/:id/edit' => 'books#edit', as: 'edit_book'
  
  # データを保存するためのルート
  post 'books'       => 'books#create'

  # Rails 8の設定
  get "up" => "rails/health#show", as: :rails_health_check
end