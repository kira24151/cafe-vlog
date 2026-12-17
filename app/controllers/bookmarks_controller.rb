class BookmarksController < ApplicationController
  before_action :authenticate_user!

  def create
    cafe = Cafe.find(params[:cafe_id])
    current_user.bookmarks.find_or_create_by!(cafe: cafe)
    redirect_to cafe_path(cafe), notice: "マイマップに「行きたい」登録しました。"
  end

  def destroy
    cafe = Cafe.find(params[:cafe_id])
    current_user.bookmarks.find_by(cafe: cafe)&.destroy
    redirect_to cafe_path(cafe), notice: "マイマップから解除しました。", status: :see_other
  end
end