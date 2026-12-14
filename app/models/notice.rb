class Notice < ApplicationRecord
  has_one_attached :images

  validates :title, presence: true
  validates :content, presence: true
end