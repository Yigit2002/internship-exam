class CourseReviewsController < ApplicationController
  before_action :require_authentication
  before_action :set_course

  def create
    unless Current.user.student?
      flash[:alert] = "Sadece öğrenciler ders değerlendirebilir."
      redirect_to course_path(@course)
      return
    end

    registration = @course.course_registrations.find_by(user: Current.user)
    unless registration
      flash[:alert] = "Bu dersi değerlendirebilmek için önce kayıt olmalısınız."
      redirect_to course_path(@course)
      return
    end

    existing_review = @course.course_reviews.find_by(user: Current.user)
    if existing_review
      flash[:alert] = "Bu derse zaten değerlendirme yapmışsınız."
      redirect_to course_path(@course)
      return
    end

    @course_review = @course.course_reviews.build(course_review_params)
    @course_review.user = Current.user

    if @course_review.save
      flash[:notice] = "Değerlendirmeniz başarıyla kaydedildi."
    else
      flash[:alert] = "Yıldız boş olamaz ve değerlendirme en az 10 karakter olmalıdır."
    end

    redirect_to course_path(@course)
  end

  def destroy
    @course_review = @course.course_reviews.find_by(id: params[:id], user: Current.user)
    
    if @course_review
      @course_review.destroy
      flash[:notice] = "Değerlendirmeniz silindi."
    else
      flash[:alert] = "Değerlendirme bulunamadı."
    end

    redirect_to course_path(@course)
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def course_review_params
    params.require(:course_review).permit(:rating, :comment)
  end
end
