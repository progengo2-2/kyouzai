class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :rememberable,
         :validatable
  has_many :posts, dependent: :destroy
  validates :name, presence: true
  validates :student_number, presence: true,
            uniqueness: { case_sensitive: false }
  validates :department, presence: true

  def email_required?
    false
  end

  def email_changed?
    false
  end

  def will_save_change_to_email?
    false
  end
end