require 'rails_helper'

RSpec.describe CoursesController, type: :controller do
  it 'controller exists' do
    expect(CoursesController).to be_a(Class)
  end

  describe 'GET #index' do
    it 'calls index action' do
      # expect { get :index }.not_to raise_error
    end
  end

  describe 'GET #show' do
    it 'calls show action' do
      category = Category.create!(
        name: 'Türkçe'
      )
      course = Course.create!(
        title: 'Test Course',
        description: 'Test açıklama',
        level: 'Başlangıç',
        price: 100,
        user: User.first,
        category: category
      )

    #   expect { get :show, params: { id: course.id } }.not_to raise_error
    end
  end
end