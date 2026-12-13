class Post < ApplicationRecord
  belongs_to :user

  has_one_attached :pdf
  has_many_attached :images

  validates :title, presence: true
  validates :subject, presence: true

  validate :pdf_format
  has_many :likes, dependent: :destroy
  validate :image_format

  has_many :comments, dependent: :destroy
  has_one_attached :image
  
  private

  def pdf_format
    return unless pdf.attached?

    unless pdf.content_type == "application/pdf"
      errors.add(:pdf, "はPDF形式にしてください")
    end

    if pdf.byte_size > 20.megabytes
      errors.add(:pdf, "は20MB以下にしてください")
    end
  end

  def image_format
    images.each do |image|
      unless ["image/jpeg", "image/png", "image/webp"].include?(image.content_type)
        errors.add(:images, "はJPG・PNG・WebP形式にしてください")
      end

      if image.byte_size > 10.megabytes
        errors.add(:images, "は1枚10MB以下にしてください")
      end
    end
  end
end