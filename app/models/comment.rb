class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :teacher, class_name: 'User', foreign_key: 'teacher_user_id'
  
  validates :content, presence: true, length: { minimum: 5, maximum: 500 }
end
