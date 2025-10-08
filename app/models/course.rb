class Course < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :course_registrations, dependent: :destroy
  has_many :registered_users, through: :course_registrations, source: :user
  has_many :course_reviews, dependent: :destroy

  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, presence: true, length: { minimum: 10 }
  validates :level, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  enum :status, { active: 0, inactive: 1 }

  LEVELS = ['Başlangıç', 'Orta', 'İleri']

  def average_rating
    return 0 if course_reviews.empty?
    course_reviews.average(:rating).round(1)
  end
end
