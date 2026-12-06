class Session < ApplicationRecord
  belongs_to :skill
  belongs_to :requester, class_name: "User"

  validates :scheduled_at, presence: true
  validates :status, inclusion: { in: %w[pending approved completed] }
end