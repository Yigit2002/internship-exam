require 'rails_helper'

RSpec.describe UsersController, type: :controller do
  it 'controller exists' do
    expect(UsersController).to be_a(Class)
  end

  describe 'GET #show' do
    it 'calls show action' do
      user = User.create!(
        email_address: 'test_controller@example.com',
        password: '1234567',
        first_name: 'Test',
        last_name: 'User',
        role: 'student'
      )
      
      allow(Current).to receive(:user).and_return(user)
      
      expect { get :show }.not_to raise_error
    end
  end

  describe 'GET #my_students' do
    it 'allows teacher access' do
      teacher = User.create!(
        email_address: 'teacher_controller@example.com',
        password: '1234567',
        first_name: 'Teacher',
        last_name: 'User', 
        role: 'teacher'
      )
      
      allow(Current).to receive(:user).and_return(teacher)
      
      expect { get :my_students }.not_to raise_error
    end

    it 'redirects student users' do
      student = User.create!(
        email_address: 'student_controller@example.com',
        password: '123456',
        first_name: 'Student',
        last_name: 'User',
        role: 'student'
      )
      
      allow(Current).to receive(:user).and_return(student)
      
      get :my_students
      expect(response).to be_redirect
    end
  end
end