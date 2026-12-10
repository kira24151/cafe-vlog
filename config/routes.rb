Rails.application.routes.draw do
  devise_for :users
  root "cafes#map" # アプリを開いたら最初に地図画面を表示

  resources :cafes, only: [:index, :show] do
    collection do
      get :map     # 全体マップ
      get :my_map  # マイマップ
    end
    resource :bookmark, only: [:create, :destroy] # 行きたい登録・解除
  end

  resources :posts, only: [:new, :create, :destroy]
  get "profile", to: "users#show", as: :profile # プロフィール（自分の投稿）
end