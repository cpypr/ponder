class LikesController < ApplicationController
  before_action :authenticated?

  def toggle
    @post = Post.find(params[:id])
    @like = @post.likes.find_by(user: Current.user)

    if @like
      @like.destroy
    else
      @post.likes.create!(user: Current.user)
    end

    redirect_back_or_to posts_path
  end
end
