class PostsController < ApplicationController
  before_action :authenticate_user!

  def new
    @post = Post.new(cafe_id: params[:cafe_id], visited_on: Date.current)
    @cafes = Cafe.order(:name)
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to cafe_path(@post.cafe), notice: "投稿しました。"
    else
      @cafes = Cafe.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @post = current_user.posts.find(params[:id])
    cafe = @post.cafe
    @post.destroy
    redirect_back_or_to cafe_path(cafe), notice: "投稿を削除しました。", status: :see_other
  end

  private

  def post_params
    params.require(:post).permit(:cafe_id, :visited_on, :content, :is_public, media: [])
  end
end