require 'rails_helper'

RSpec.describe Comment, type: :model do
  it 'can be created' do
    comment = Comment.new
    expect(comment).to be_a(Comment)
  end
 
  it 'is valid with valid attributes' do
    student = User.create!(
      email_address: 'student_comment@hotmail.com',
      password: '123456',
      first_name: 'Student',
      last_name: 'User',
      role: 'student'
    )
    
    teacher = User.create!(
      email_address: 'teacher_comment@hotmail.com',
      password: '123456',
      first_name: 'Teacher',
      last_name: 'User',
      role: 'teacher'
    )
    
    comment = Comment.new(
      content: 'Test yorum',
      user: student,
      teacher: teacher
    )
    
    expect(comment).to be_valid
  end

  it 'requires content' do
    comment = Comment.new 
    expect(comment).not_to be_valid
  end
end
