require 'rails_helper'

RSpec.describe User, type: :model do
  it 'can be created' do
    user = User.new
    expect(user).to be_a(User)
  end

  it 'is valid with all required attributes' do
    user = User.new(
      email_address: 'test@hotmail.com',
      password: '123456',
      first_name: 'Test',
      last_name: 'Kullanıcı',
      role: 'student'
    )
    
    expect(user).to be_valid
  end

  describe 'email validation' do
    it 'requires an email address' do
      user = User.new(
        password: '123456',
        first_name: 'Test',
        last_name: 'Kullanıcı',
        role: 'student'
      )
      
      expect(user).not_to be_valid
      expect(user.errors[:email_address]).to include("can't be blank")
    end
  end

  describe 'password functionality' do
    it 'can authenticate with correct password' do
      user = User.create!(
        email_address: 'test@hotmail.com',
        password: 'mypassword',
        first_name: 'Test',
        last_name: 'Kullanıcı',
        role: 'student'
      )
      
      expect(user.authenticate('mypassword')).to eq(user)
      
      expect(user.authenticate('wrongpassword')).to be false
    end
  end

  describe 'user roles' do
    it 'can be a student' do
      user = User.new(role: 'student')
      expect(user.student?).to be true
      expect(user.teacher?).to be false
    end
    
    it 'can be a teacher' do
      user = User.new(role: 'teacher')  
      expect(user.teacher?).to be true
      expect(user.student?).to be false
    end
  end
end
