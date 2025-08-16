class Book < ApplicationRecord
  has_many :loans, dependent: :destroy
  has_many :members, through: :loans

  validates :title, :author, :published_date, presence: true
  validates :title, length: { minimum: 2, maximum: 100 }
  validates :copies_count, numericality: { greater_than_or_equal_to: 0 }
  validates :isbn, length: { maximum: 32 }, allow_nil: true
end
