class CafesController < ApplicationController
  before_action :authenticate_user!, only: [:my_map]

  def map
    @cafes = Cafe.all
  end

  def index
    @cafes = Cafe.order(:name)
    if params[:keyword].present?
      keyword = "%#{ActiveRecord::Base.sanitize_sql_like(params[:keyword].strip)}%"
      @cafes = @cafes.where("LOWER(name) LIKE LOWER(?) OR LOWER(address) LIKE LOWER(?)", keyword, keyword)
    end
    @public_post_counts = Post.where(is_public: true).group(:cafe_id).count
  end

  def show
    @cafe = Cafe.find(params[:id])
    base_posts = @cafe.posts.includes(:user).with_attached_media.order(created_at: :desc)
    @posts = if user_signed_in?
               base_posts.where(is_public: true).or(base_posts.where(user_id: current_user.id))
             else
               base_posts.where(is_public: true)
             end
    @is_bookmarked = user_signed_in? && current_user.bookmarks.exists?(cafe_id: @cafe.id)
  end

  def my_map
    @cafes = current_user.bookmarked_cafes.order(:name)
  end
end