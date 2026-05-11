Rails.application.routes.draw do
  # 1. アプリのトップ画面をルートパス（/）に設定
  root to: 'homes#top'

  # 2. resourcesメソッドだけで全てのルート（index, show, edit等）を自動生成
  # これだけで book_path や edit_book_path が使えるようになります
  resources :books
end