class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @posts = @user.posts.includes(:cafe).order(created_at: :desc)
  end
end