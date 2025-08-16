class Member < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :books, through: :loans

  has_secure_password

  validates :name, presence: true, length: { minimum: 2 }
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
end
