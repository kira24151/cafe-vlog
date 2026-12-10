class Post < ApplicationRecord
  belongs_to :user
  belongs_to :cafe
  has_many_attached :media
end
