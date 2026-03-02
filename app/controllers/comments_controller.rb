class CommentsController < ApplicationController
  before_action :require_authentication

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = Current.user

    if @comment.save
      redirect_to @post, notice: "Reactie geplaatst!"
    else
      redirect_to @post, alert: "Reactie mag niet leeg zijn."
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
