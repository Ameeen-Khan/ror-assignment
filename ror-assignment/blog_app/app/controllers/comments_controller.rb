class CommentsController < ApplicationController
  before_action :authenticate_user!, except: [:show]
  load_and_authorize_resource :blog
  load_and_authorize_resource :comment, through: :blog

  def show
  end

  def new
  end

  def create
    @comment.user = current_user

    if @comment.save
      redirect_to blog_path(@blog)
    else
      render :new
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end


end
