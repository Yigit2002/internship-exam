class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :courses, dependent: :destroy
  has_many :course_registrations, dependent: :destroy
  has_many :registered_courses, through: :course_registrations, source: :course
  
  has_many :comments, dependent: :destroy
  has_many :received_comments, class_name: 'Comment', foreign_key: 'teacher_user_id', dependent: :destroy
  has_many :course_reviews, dependent: :destroy

  enum :role, { student: 0, teacher: 1 }

  validates :email_address, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true
  validates :role, presence: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  def full_name
    "#{first_name} #{last_name}"
  end
end
