class Post < ApplicationRecord
  belongs_to :user
  has_one_attached :pdf

  validates :title, presence: true
  validates :subject, presence: true

  validate :pdf_format
  has_many :likes, dependent: :destroy
  private

  def pdf_format
    return unless pdf.attached?

    unless pdf.content_type == "application/pdf"
      errors.add(:pdf, "はPDFファイルのみ投稿できます")
    end

    if pdf.byte_size > 20.megabytes
      errors.add(:pdf, "は20MB以下にしてください")
    end
  end
end