Rails.application.routes.draw do
  # アプリのトップ画面（ルートパス）を homesコントローラのtopアクションに設定
  root to: 'homes#top'

  # resourcesメソッドで、booksに関する7つのルートを自動生成
  resources :books
end