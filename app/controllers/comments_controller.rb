class CommentsController < ApplicationController
  before_action :require_authentication
  before_action :ensure_admin, only: [ :destroy ]

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = Current.user

    if @comment.save
      redirect_back_or_to posts_path, notice: "Reactie geplaatst!"
    else
      redirect_back_or_to posts_path, alert: "Reactie kon niet worden geplaatst."
    end
  end

  def destroy
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
    @comment.destroy
    redirect_back_or_to posts_path, notice: "Reactie verwijderd."
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end

  def ensure_admin
    unless Current.user.admin?
      redirect_back_or_to posts_path, alert: "Niet geautoriseerd."
    end
  end
end
