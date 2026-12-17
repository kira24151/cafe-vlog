class Post < ApplicationRecord
  belongs_to :user
  belongs_to :cafe
  has_many_attached :media

  attribute :is_public, :boolean, default: true

  validates :visited_on, presence: true
  validates :content, presence: true
end