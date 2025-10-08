class Api::V1::TeachersController < ActionController::API
  def index
    @teachers = User.all
    
    teachers_data = @teachers.map do |teacher|
      {
        id: teacher.id,
        name: teacher.full_name,
        bio: teacher.biography || "",
        course_count: teacher.courses.where(status: :active).count,
        average_rating: calculate_teacher_average_rating(teacher)
      }
    end
    
    render json: teachers_data
  end

  def show
    @teacher = User.find(params[:id])
    
    teacher_data = {
      id: @teacher.id,
      name: @teacher.full_name,
      email: @teacher.email_address,
      bio: @teacher.biography || "",
      course_count: @teacher.courses.where(status: :active).count,
      average_rating: calculate_teacher_average_rating(@teacher),
      courses: @teacher.courses.where(status: :active).map do |course|
        {
          id: course.id,
          title: course.title,
          level: course.level,
          price: course.price,
          rating: course.average_rating,
          category: course.category&.name
        }
      end,
      comments: @teacher.received_comments.order(created_at: :desc).map do |comment|
        {
          id: comment.id,
          content: comment.content,
          user_name: comment.user.full_name,
          created_at: comment.created_at
        }
      end
    }
    
    render json: teacher_data
  end

  private

  def calculate_teacher_average_rating(teacher)
    all_reviews = CourseReview.joins(:course).where(course: { user: teacher })
    return 0 if all_reviews.empty?
    all_reviews.average(:rating).round(1)
  end
end