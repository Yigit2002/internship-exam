class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_comment, only: [:destroy]
  
  def create
    @teacher = User.find(params[:teacher_id])
    
    if Current.user.teacher? && Current.user.id == @teacher.id
      redirect_to profile_path(@teacher), alert: "Kendi profilinize yorum yapamazsınız."
      return
    end
    
    @comment = Current.user.comments.build(comment_params)
    @comment.teacher_user_id = @teacher.id
    
    if @comment.save
      redirect_to profile_path(@teacher), notice: "Yorumunuz başarıyla eklendi."
    else
      redirect_to profile_path(@teacher), alert: "Yorum eklenirken bir hata oluştu."
    end
  end

  def destroy
    if @comment.user == Current.user
      @comment.destroy
      redirect_to courses_path, notice: "Yorumunuz silindi."
    else
      redirect_to courses_path, alert: "Bu yorumu silemezsiniz."
    end
  end
  
  private
  
  def find_comment
    @comment = Comment.find(params[:id])
  end
  
  def comment_params
    params.require(:comment).permit(:content)
  end
  
  def authenticate_user!
    redirect_to new_session_path unless Current.user
  end
end
