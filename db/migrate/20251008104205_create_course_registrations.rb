class CreateCourseRegistrations < ActiveRecord::Migration[8.0]
  def change
    create_table :course_registrations do |t|
      t.references :user, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.datetime :registered_at

      t.timestamps
    end
    
    add_index :course_registrations, [:user_id, :course_id], unique: true
  end
end
