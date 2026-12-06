class Skill < ApplicationRecord
  belongs_to :user
  has_many :sessions, dependent: :destroy

  validates :title, presence: true
  validates :category, presence: true
end