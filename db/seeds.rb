# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Cafe.find_or_create_by!(name: "すずかけ珈琲（テスト店舗）") do |cafe|
  cafe.address = "島根県出雲市今市町"
  cafe.latitude = 35.3670
  cafe.longitude = 132.7547
  cafe.description = "落ち着いた雰囲気のコミュニティカフェ。Wi-Fi・電源完備。"
end