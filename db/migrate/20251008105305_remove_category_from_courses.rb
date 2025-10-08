class RemoveCategoryFromCourses < ActiveRecord::Migration[8.0]
  def change
    remove_column :courses, :category, :string
  end
end
