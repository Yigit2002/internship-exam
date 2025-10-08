class UsersController < ApplicationController
  def show
    @user = Current.user
  end

  def my_courses
    @registered_courses = Current.user.registered_courses.where(status: :active)
  end

  def my_students
    redirect_to root_path, alert: "Bu sayfaya sadece öğretmenler erişebilir!" unless Current.user.teacher?
    
    @teacher_courses = Current.user.courses.includes(:course_registrations, :registered_users)
  end
end