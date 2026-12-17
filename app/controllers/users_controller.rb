class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @posts = @user.posts.includes(:cafe).with_attached_media.order(created_at: :desc)
    @bookmark_count = @user.bookmarks.count
  end
end