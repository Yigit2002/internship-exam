class Category < ApplicationRecord
  has_many :courses, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true, length: { minimum: 2, maximum: 50 }
  validates :description, length: { maximum: 500 }
end
