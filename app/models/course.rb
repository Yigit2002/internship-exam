class Course < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :course_registrations, dependent: :destroy
  has_many :registered_users, through: :course_registrations, source: :user

  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :level, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  enum :status, { active: 0, inactive: 1 }

  LEVELS = ['Başlangıç', 'Orta', 'İleri']
end
