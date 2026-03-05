class Post < ApplicationRecord
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

  has_many_attached :images

  validates :title, presence: true, length: { maximum: 100 }
  validates :body, presence: true, length: { maximum: 280 } # Twitter's limit

  validate :validate_image_count

  broadcasts_refreshes

  private

  def validate_image_count
    if images.attached? && images.count > 3
      errors.add(:images, "mag maximaal 3 foto's bevatten")
    end
  end
end
