class CommentsController < ApplicationController
  before_action :require_authentication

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

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
