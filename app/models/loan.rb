class Loan < ApplicationRecord
  belongs_to :book
  belongs_to :member

  enum status: { borrowed: 0, returned: 1, overdue: 2 }

  validates :due_date, presence: true
  validate  :due_date_cannot_be_in_the_past

  private

  def due_date_cannot_be_in_the_past
    errors.add(:due_date, "can't be in the past") if due_date.present? && due_date < Date.current
  end
end
