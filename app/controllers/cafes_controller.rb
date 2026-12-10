class CafesController < ApplicationController
  before_action :authenticate_user!, only: [:my_map]

  def map
    @cafes = Cafe.all
  end

  def index
    @cafes = Cafe.all
    if params[:keyword].present?
      @cafes = @cafes.where("name LIKE ? OR address LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
    end
  end

  def show
    @cafe = Cafe.find(params[:id])
    # 公開投稿、またはログイン中のユーザー自身の投稿を表示
    @posts = @cafe.posts.where(is_public: true).or(@cafe.posts.where(user: current_user)).order(created_at: :desc)
  end

  def my_map
    @cafes = current_user.bookmarked_cafes
  end
end