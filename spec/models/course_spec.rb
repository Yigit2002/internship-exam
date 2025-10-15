require 'rails_helper'

RSpec.describe Course, type: :model do
  it 'can be created' do
    course = Course.new
    expect(course).to be_a(Course)
  end

  it 'is valid with all required attributes' do

    user = User.create!(
      email_address: 'teacher@hotmail.com',
      password: 'password123',
      first_name: 'Teacher',
      last_name: 'User',
      role: 'teacher'
    )
    
    category = Category.create!(name: 'Test Category')
    
    course = Course.new(
      title: 'Test Course',
      description: 'This is a test course.',
      level: 'Başlangıç',
      price: 100,
      status: 'active',
      user: user,      
      category: category  
    )

    expect(course).to be_valid
  end

  describe 'title validation' do
    it 'requires a title' do
      course = Course.new(
        description: 'This is a test course.',
      )

      expect(course).not_to be_valid
      expect(course.errors[:title]).to include("can't be blank")
    end
  end
end
