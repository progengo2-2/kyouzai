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

  validates :student_number,
          presence: true,
          uniqueness: { case_sensitive: false },
          format: {
            with: /\A[medjc][0-9]{4}\z/,
            message: "はm・e・d・j・cのいずれかの小文字と数字4桁で入力してください"
          }

  DEPARTMENT_CODES = {
  "m" => "機械工学科",
  "e" => "電気情報工学科",
  "d" => "電子制御工学科",
  "j" => "情報工学科",
  "c" => "環境・建設工学科"
}.freeze

validate :student_number_matches_department
has_many :likes, dependent: :destroy

has_many :comments, dependent: :destroy

def student_number_matches_department
  return if student_number.blank?

  expected_department = DEPARTMENT_CODES[student_number[0]]

  if expected_department != department
    errors.add(:department,
      "が学生番号の学科記号と一致していません")
  end
end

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