class CoursesController < ApplicationController
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  before_action :ensure_teacher, only: [:new, :create, :edit, :update, :destroy]
  before_action :ensure_own_course, only: [:edit, :update, :destroy]

  def index
    @courses = Course.where(status: :active)
  end

  def show
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    @course.user = Current.user
    
    if @course.save
      redirect_to @course, notice: "Ders başarıyla oluşturuldu!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to @course, notice: "Ders başarıyla güncellendi!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    redirect_to courses_path, notice: "Ders başarıyla silindi!"
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:title, :description, :category_id, :level, :price, :status)
  end

  def ensure_teacher
    redirect_to courses_path, alert: "Bu işlem için öğretmen yetkisi gerekiyor!" unless Current.user.teacher?
  end

  def ensure_own_course
    redirect_to courses_path, alert: "Bu dersi düzenleme yetkiniz yok!" unless @course.user == Current.user
  end
end