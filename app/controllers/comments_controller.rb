class CommentsController < ApplicationController
  before_action :authenticate_user!

  def create
    @post = Post.find(params[:post_id])

    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to post_path(@post),
                  notice: "コメントを投稿しました",
                  status: :see_other
    else
      redirect_to post_path(@post),
                  alert: "コメントは1〜500文字で入力してください",
                  status: :see_other
    end
  end

  def destroy
    @post = Post.find(params[:post_id])

    @comment = @post.comments
                    .where(user_id: current_user.id)
                    .find(params[:id])

    @comment.destroy!

    redirect_to post_path(@post),
                notice: "コメントを削除しました",
                status: :see_other
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end