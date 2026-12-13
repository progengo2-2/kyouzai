class User < ApplicationRecord
  devise :database_authenticatable,
         :registerable,
         :rememberable,
         :validatable

  validates :name, presence: true
  validates :student_number, presence: true,
            uniqueness: { case_sensitive: false }
  validates :department, presence: true

  validates :student_number,
          presence: true,
          uniqueness: { case_sensitive: false },
          format: {
            with: /\A[medjc][0-9]{4}\z/,
            message: "はm・e・d・j・cのいずれかの小文字と数字4桁で入力してください"
          }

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