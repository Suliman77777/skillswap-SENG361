class User < ApplicationRecord
  has_many :skills, dependent: :destroy
  has_many :requested_sessions, class_name: "Session", foreign_key: "requester_id", dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: %w[member coordinator] }
end