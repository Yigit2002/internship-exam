class CourseReview < ApplicationRecord
  belongs_to :user
  belongs_to :course
  
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :comment, presence: true, length: { minimum: 10, maximum: 500 }
  validates :user_id, uniqueness: { scope: :course_id }
end
