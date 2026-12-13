class PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_own_post, only: [:edit, :update, :destroy]

  def index
  @posts = Post.includes(:user).order(created_at: :desc)

  if params[:category].present?
    @posts = @posts.where(category: params[:category])
  end

end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to root_path, notice: "投稿しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to root_path, notice: "更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to root_path, notice: "削除しました",
                status: :see_other
  end

  private

  def set_own_post
    @post = current_user.posts.find(params[:id])
  end

   def post_params
  params.require(:post).permit(
    :title,
    :subject,
    :content,
    :category,
    :pdf,
    images: []
  )
end
end