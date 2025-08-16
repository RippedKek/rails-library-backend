class Member < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :books, through: :loans

  validates :name, presence: true, length: { minimum: 2 }
  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP }
end
