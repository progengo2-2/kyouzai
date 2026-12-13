class LikesController < ApplicationController
  before_action :authenticate_user!

  def create
    post = Post.find(params[:post_id])
    current_user.likes.find_or_create_by!(post: post)

    redirect_to posts_path
  end

  def destroy
    post = Post.find(params[:post_id])
    current_user.likes.find_by(post: post)&.destroy

    redirect_to posts_path, status: :see_other
  end
end