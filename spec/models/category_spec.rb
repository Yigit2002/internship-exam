require 'rails_helper'

RSpec.describe Category, type: :model do
  it 'can be created' do
    category = Category.new
    expect(category).to be_a(Category)
  end

  it 'is valid with valid attributes' do
    category = Category.new(name: 'Programlama')
    expect(category).to be_valid
  end

  it 'requires a name' do
    category = Category.new 
    expect(category).not_to be_valid
  end
end