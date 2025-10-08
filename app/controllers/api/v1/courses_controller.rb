class Api::V1::CoursesController < ActionController::API
  def index
    @courses = Course.includes(:user, :category, :course_reviews).where(status: :active)
    
    courses_data = @courses.map do |course|
      {
        id: course.id,
        title: course.title,
        description: course.description,
        level: course.level,
        price: course.price,
        teacher_name: course.user.full_name,
        rating: course.average_rating,
        category: course.category&.name
      }
    end
    
    render json: courses_data
  end

  def show
    @course = Course.includes(:user, :category, :course_reviews).find(params[:id])
    
    course_data = {
      id: @course.id,
      title: @course.title,
      description: @course.description,
      level: @course.level,
      price: @course.price,
      status: @course.status,
      teacher_name: @course.user.full_name,
      rating: @course.average_rating,
      category: @course.category&.name,
      created_at: @course.created_at,
      updated_at: @course.updated_at
    }
    
    render json: course_data
  end

  private

  def course_params
    params.require(:course).permit(:title, :description, :category_id, :level, :price, :status)
  end
end