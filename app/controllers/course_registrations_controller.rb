class CourseRegistrationsController < ApplicationController
  def create
    @course = Course.find(params[:course_id])
    
    if Current.user.teacher?
      redirect_to @course, alert: "Öğretmenler derse kayıt olamaz!"
      return
    end

    if Current.user.registered_courses.include?(@course)
      redirect_to @course, alert: "Bu derse zaten kayıtlısınız!"
      return
    end

    @registration = CourseRegistration.new(user: Current.user, course: @course)
    
    if @registration.save
      redirect_to @course, notice: "Derse başarıyla kayıt oldunuz!"
    else
      redirect_to @course, alert: "Kayıt olurken hata oluştu!"
    end
  end

  def destroy
    @registration = Current.user.course_registrations.find(params[:id])
    @course = @registration.course
    @registration.destroy
    redirect_to @course, notice: "Ders kaydınız iptal edildi!"
  end
end